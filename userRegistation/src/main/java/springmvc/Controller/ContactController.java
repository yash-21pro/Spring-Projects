package springmvc.Controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import springmvc.Model.User;
import springmvc.service.UserService;

@Controller
public class ContactController {

	@Autowired
	private UserService userservice;

	@RequestMapping("/contact")
	public String contact(Model m) {
		m.addAttribute("Header", "My Login Page");
		m.addAttribute("Desc", "welcome ");
		return "contact";
	}

	@RequestMapping(path = "/processform", method = RequestMethod.POST)
	public String handleform(@ModelAttribute User user, Model model) {

		System.out.println(user);

		if (user.getName().isBlank() || user.getEmail().isBlank() || user.getPassword().isBlank()) {
			return "redirect:/contact ";
		}
		model.addAttribute("Header", "My Data page");
		model.addAttribute("Desc", "welcome ");

		int createdUser = this.userservice.createUser(user); // ✅ now NOT null
		model.addAttribute("msg", "user created with id " + createdUser);
		return "success";
	}
}
