package com.ritela.rest;

import jakarta.ws.rs.ApplicationPath;
import jakarta.ws.rs.core.Application;

// Esta anotación define que todas nuestras APIs empezarán con /api
@ApplicationPath("/api")
public class Rest extends Application {
}