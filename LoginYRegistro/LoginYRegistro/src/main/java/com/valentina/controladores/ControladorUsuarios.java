package com.valentina.controladores;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.valentina.modelos.Usuario;
import com.valentina.modelos.UsuarioLogin;
import com.valentina.servicios.ServicioUsuarios;

import jakarta.validation.Valid;

@Controller
public class ControladorUsuarios {

	@Autowired
	private ServicioUsuarios servicio;

	@GetMapping("/")
	public String index(@ModelAttribute("usuario") Usuario usuario,
			@ModelAttribute("usuarioLogin") UsuarioLogin usuarioLogin) {
		return "index.jsp";
	}

//parte registro
	@PostMapping("/procesa/registro")
	public String procesarRegistro(@Valid @ModelAttribute("usuario") Usuario usuario, BindingResult result,
			Model model) {

		result = servicio.validarRegistro(result, usuario);

		if (result.hasErrors()) {
			model.addAttribute("usuarioLogin", new UsuarioLogin());
			return "index.jsp";
		} else {
			servicio.crear(usuario);
			return "redirect:/inicio";
		}
	}

//parte login
	@PostMapping("/procesa/login")
	public String procesarLogin(@Valid @ModelAttribute("usuarioLogin") UsuarioLogin usuarioLogin,
			BindingResult result, Model model) {

		result = servicio.validarLogin(result, usuarioLogin);

		if (result.hasErrors()) {
			model.addAttribute("usuario", new Usuario());
			return "index.jsp";
		} else {
			return "redirect:/inicio";
		}
	}

	@GetMapping("/inicio")
	public String inicio() {
		return "inicio.jsp";
	}

}