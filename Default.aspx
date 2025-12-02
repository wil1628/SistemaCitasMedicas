<%@ Page Title="Inicio - Sistema de Citas Médicas" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.vb" Inherits="SistemaCitasMedicas._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

    <style>
        .section-card {
            border-radius: 18px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }

            .section-card:hover {
                transform: translateY(-6px);
                box-shadow: 0px 8px 18px rgba(0, 0, 0, .25);
            }
    </style>

    <div class="container mt-4">

        <!-- HERO / PORTADA -->
        <section style="background-color: #13444d; border-radius: 18px; padding: 60px 30px;">
            <h1 class="text-center fw-bold mb-3" style="color: #ffffff;">Sistema de Citas Médicas
            </h1>
            <p class="lead text-center" style="color: #c7c7c7;">
                Controle sus pacientes, doctores y citas de manera rápida, moderna y segura.
            </p>

            <div class="text-center mt-4">
                <a href="Auth/FormLogin.aspx" class="btn"
                    style="background-color: #4f784e; color: white; padding: 12px 24px; border-radius: 10px; transition: 0.3s;"
                    onmouseover="this.style.backgroundColor='#2d5e4c'"
                    onmouseout="this.style.backgroundColor='#4f784e'">
                    <i class="fa-solid fa-calendar-check"></i> Agendar una Cita
                </a>
            </div>
        </section>


        <!-- ESPECIALIDADES -->
        <section class="mt-5">
            <h2 class="text-center fw-bold mb-4" style="color: #c7c7c7;">Algunas de Nuestras Especialidades</h2>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card section-card h-100 border-0 shadow-sm p-4" style="background: #939473;">
                        <div class="text-center">
                            <i class="fa-solid fa-user-doctor fa-3x mb-3" style="color: #ffffff;"></i>
                            <h5 class="fw-bold text-white">Medicina General</h5>
                            <p class="text-light">Atención primaria para todo tipo de paciente.</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card section-card h-100 border-0 shadow-sm p-4" style="background: #4f784e;">
                        <div class="text-center">
                            <i class="fa-solid fa-heart-pulse fa-3x mb-3" style="color: #ffffff;"></i>
                            <h5 class="fw-bold text-white">Cardiología</h5>
                            <p class="text-light">Diagnóstico y tratamiento de enfermedades del corazón.</p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card section-card h-100 border-0 shadow-sm p-4" style="background: #2d5e4c;">
                        <div class="text-center">
                            <i class="fa-solid fa-baby fa-3x mb-3" style="color: #ffffff;"></i>
                            <h5 class="fw-bold text-white">Pediatría</h5>
                            <p class="text-light">Cuidado especializado para niños y adolescentes.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>


        <!-- INFO IMPORTANTE -->
        <section class="mt-5">
            <h2 class="text-center fw-bold mb-4" style="color: #c7c7c7;">Información Importante</h2>

            <div class="alert d-flex align-items-center shadow-sm p-4"
                style="background: #939473; border-radius: 12px; color: white;">
                <i class="fa-solid fa-clock fa-2x me-3"></i>
                <div>
                    <strong>Horarios de Atención:</strong><br />
                    Lunes a Viernes: 8:00 a.m. a 6:00 p.m.
                    <br />
                    Sábados: 8:00 a.m. a 12:00 p.m.
                </div>
            </div>

            <div class="alert shadow-sm p-4 mt-3"
                style="background: #4f784e; border-radius: 12px; color: white;">
                <i class="fa-solid fa-calendar-check fa-2x me-3"></i>
                Los pacientes registrados pueden agendar citas desde la sección <b>Citas</b>.
            </div>
        </section>


        <!-- NUEVA SECCIÓN: AGENDAR CITA -->
        <section class="mt-5 mb-5 text-center p-4"
            style="background: #252326; border-radius: 18px; color: white;">
            <h2 class="fw-bold">¿Deseas agendar una cita?</h2>
            <p class="mt-2" style="color: #c7c7c7;">Inicia sesión o regístrate para poder continuar.</p>

            <div class="mt-3 d-flex justify-content-center gap-3">
                <a href="Auth/FormLogin.aspx" class="btn"
                    style="background-color: #2d5e4c; color: white; padding: 10px 20px; border-radius: 10px; transition: 0.3s;"
                    onmouseover="this.style.backgroundColor='#13444d'"
                    onmouseout="this.style.backgroundColor='#2d5e4c'">Iniciar Sesión
                </a>

                <a href="Auth/FormRegistro.aspx" class="btn"
                    style="background-color: #4f784e; color: white; padding: 10px 20px; border-radius: 10px; transition: 0.3s;"
                    onmouseover="this.style.backgroundColor='#13444d'"
                    onmouseout="this.style.backgroundColor='#4f784e'">Registrarse
                </a>
            </div>
        </section>

    </div>

</asp:Content>

