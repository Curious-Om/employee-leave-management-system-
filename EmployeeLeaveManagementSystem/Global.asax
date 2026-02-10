<%-- 
  ============================================================
  FILE:    Global.asax
  PURPOSE: Application-level event handlers.
           This file runs code when the application starts,
           ends, or encounters an error.
           For this simple project we leave the handlers empty.
  ============================================================
--%>
<%@ Application Language="C#" %>

<script runat="server">

    /// <summary>
    /// Fires once when the web application first starts.
    /// </summary>
    void Application_Start(object sender, EventArgs e)
    {
        // Application startup code can go here
    }

    /// <summary>
    /// Fires when an unhandled error occurs anywhere in the application.
    /// </summary>
    void Application_Error(object sender, EventArgs e)
    {
        // Error-handling code can go here
    }

    /// <summary>
    /// Fires when a new user session begins.
    /// </summary>
    void Session_Start(object sender, EventArgs e)
    {
        // Session startup code can go here
    }

</script>
