# Project Blueprint

## Overview

This document outlines the plan for diagnosing and fixing Application Not Responding (ANR) errors in the Flutter application.

## Current Task: Diagnose and Fix ANRs

### Plan

1.  **Identify Blocking Operations:**
    *   Search for synchronous or heavy computations in `initState()`, `build()`, or constructors.
    *   Move heavy computations to background isolates using `compute()`.

2.  **Ensure Asynchronous I/O and Network Calls:**
    *   Verify that all I/O and network operations are asynchronous using `async`/`await`.
    *   Ensure that these operations are not called directly in `build` methods.

3.  **Use Isolates for CPU-Intensive Tasks:**
    *   For any CPU-intensive tasks, use `compute()` or `Isolate.spawn()` to offload the work from the main UI thread.

4.  **Defer Heavy Initialization Logic:**
    *   Minimize the work done in the app's startup/splash screen.
    *   Use `WidgetsBinding.instance.addPostFrameCallback` to postpone heavy initialization until after the first frame has been rendered.

5.  **Implement Loading Indicators:**
    *   While waiting for long-running tasks, display loading indicators (e.g., `CircularProgressIndicator`) to provide feedback to the user.

6.  **Check for Deadlocks and Thread Waiting:**
    *   Avoid using `.wait()` or blocking `.then()` calls on `Future`s in the main thread.
    *   Review the code for any locks or synchronized shared resources that could block the main thread.

7.  **Optimize Widget Rebuilds:**
    *   Use `const` for widgets where possible to prevent unnecessary rebuilds.
    *   Use `ValueListenableBuilder` or `StreamBuilder` to rebuild only the necessary parts of the UI.

8.  **Performance Profiling:**
    *   Use Flutter DevTools to profile the application's performance and identify bottlenecks.
    *   Monitor for frame drops and slow frames.

### Steps

1.  **Examine `main.dart`:** No issues found. The app uses `FutureBuilder` for proper asynchronous initialization.
2.  **Examine `phone_number_generator.dart`:**
    *   **Issue:** The `generateBulkPhoneNumbers` function contains a synchronous `while` loop that can block the main UI thread, especially when generating a large number of unique phone numbers. This is a likely cause of ANRs.
    *   **Solution:** Move the synchronous `while` loop to a background isolate using the `compute` function. This will offload the heavy computation from the main thread, preventing the UI from freezing.
3.  **Update `blueprint.md`:** The blueprint has been updated with these findings.
4.  **Implement Changes:**
    *   Modify `phone_number_generator.dart` to use `compute`.
    *   Update any UI code that calls `generateBulkPhoneNumbers` to handle the asynchronous nature of the new implementation and show a loading indicator.
5.  **Summarize Changes:** After implementation, a summary of the changes will be provided.
