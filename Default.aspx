<%@ Page Title="Inicio - Sistema de Citas Médicas" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="SistemaCitasMedicas._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">

        <!-- Encabezado principal -->
        <div class="text-center mb-4">
            <h1 class="display-5 text fw-bold">Sistema de Control de Citas Médicas</h1>
            <p class="lead text-muted">Gestione sus pacientes, doctores y citas de manera eficiente y moderna.</p>
        </div>

        <!-- Sección de especialidades -->
        <section class="mt-5">
            <h2 class="mb-3">Nuestras Especialidades</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 border-0">
                        <div class="card-body text-center">
                            <i class="fa fa-stethoscope fa-3x text-primary mb-3"></i>
                            <h5 class="card-title">Medicina General</h5>
                            <p class="card-text">Atención integral y diagnósticos básicos para toda la familia.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 border-0">
                        <div class="card-body text-center">
                            <i class="fa fa-heartbeat fa-3x text-danger mb-3"></i>
                            <h5 class="card-title">Cardiología</h5>
                            <p class="card-text">Prevención, diagnóstico y tratamiento de enfermedades del corazón.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 border-0">
                        <div class="card-body text-center">
                            <i class="fa fa-user-md fa-3x text-success mb-3"></i>
                            <h5 class="card-title">Pediatría</h5>
                            <p class="card-text">Cuidado especializado para el bienestar y desarrollo de los niños.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Sección informativa -->
        <section class="mt-5">
            <h2 class="text-secondary mb-3">Información Importante</h2>
            <div class="alert alert-info shadow-sm">
                <h5><i class="fa fa-info-circle"></i>Horarios de Atención</h5>
                <p>Lunes a Viernes de 8:00 a.m. a 6:00 p.m. | Sábados de 8:00 a.m. a 12:00 p.m.</p>
            </div>

            <div class="alert alert-success shadow-sm mt-3">
                <h5><i class="fa fa-calendar-check"></i>Cómo reservar una cita</h5>
                <p>Los pacientes registrados pueden reservar citas desde la sección <strong>“Citas”</strong> del sistema.</p>
            </div>
        </section>

        <!-- Pie de página -->
        <footer class="mt-5 text-center text-muted small">
            <hr />
            <p>&copy; 2025 Clínica Salud Integral - Todos los derechos reservados</p>
        </footer>

    </div>
</asp:Content>
