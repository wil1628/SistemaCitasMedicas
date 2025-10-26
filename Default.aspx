<%@ Page Title="Inicio - Sistema de Citas Médicas" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="SistemaCitasMedicas._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-4">

        <!-- Encabezado principal -->
        <div class="text-center mb-4">
            <h1 class="display-5 text fw-bold" style="color: #ffffff;">Sistema de Control de Citas Médicas</h1>
            <p class="lead" style="color: #c7c7c7;">Gestione sus pacientes, doctores y citas de manera eficiente y moderna.</p>
        </div>

        <!-- Sección de especialidades -->
        <section class="mt-5" style="color: #2f4f4f; padding: 50px 20px; border-radius: 15px;">
            <h2 class="mb-3" style="color: #c7c7c7; text-align: center; font-weight: bold;">Nuestras Especialidades</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 border-0" style="border-radius: 15px; transition: transform 0.3s; cursor: pointer;"
                        onmouseover="this.style.transform='scale(1.05)'" onmouseout="this.style.transform='scale(1)'">
                        <div class="card-body text-center">
                            <h5 class="card-title" style="font-weight: bold;">Medicina General</h5>
                            <p class="card-text" style="color: #6c757d;">Atención integral y diagnósticos básicos para toda la familia.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 border-0" style="border-radius: 15px; transition: transform 0.3s; cursor: pointer;" onmouseover="this.style.transform='scale(1.05)'" onmouseout="this.style.transform='scale(1)'">
                        <div class="card-body text-center">
                            <i class="fa fa-heartbeat fa-3x text-danger mb-3"></i>
                            <h5 class="card-title" style="font-weight: bold;">Cardiología</h5>
                            <p class="card-text" style="color: #6c757d;">Prevención, diagnóstico y tratamiento de enfermedades del corazón.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card shadow-sm h-100 border-0" style="border-radius: 15px; transition: transform 0.3s; cursor: pointer;" onmouseover="this.style.transform='scale(1.05)'" onmouseout="this.style.transform='scale(1)'">
                        <div class="card-body text-center">
                            <i class="fa fa-user-md fa-3x text-success mb-3"></i>
                            <h5 class="card-title" style="font-weight: bold;">Pediatría</h5>
                            <p class="card-text" style="color: #6c757d;">Cuidado especializado para el bienestar y desarrollo de los niños.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>


        <!-- Sección informativa -->
        <section class="mt-5" style="padding: 40px 20px; border-radius: 15px;">
            <h2 class="mb-4" style="color: #c7c7c7; text-align: center; font-weight: bold;">Información Importante</h2>

            <div class="alert shadow-sm" style="background: linear-gradient(90deg, #d0ebff, #a5d8ff); color: #0c5460; border-radius: 12px; border: none; padding: 20px;">
                <h5 style="font-weight: bold;"><i class="fa fa-info-circle"></i>Horarios de Atención</h5>
                <p style="margin-bottom: 0;">Lunes a Viernes de 8:00 a.m. a 6:00 p.m. | Sábados de 8:00 a.m. a 12:00 p.m.</p>
            </div>

            <div class="alert shadow-sm mt-3" style="background: linear-gradient(90deg, #d3f9d8, #95f0a1); color: #155724; border-radius: 12px; border: none; padding: 20px;">
                <h5 style="font-weight: bold;"><i class="fa fa-calendar-check"></i>Cómo reservar una cita</h5>
                <p style="margin-bottom: 0;">Los pacientes registrados pueden reservar citas desde la sección <strong>“Citas”</strong> del sistema.</p>
            </div>
        </section>


    </div>
</asp:Content>
