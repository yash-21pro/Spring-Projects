package springmvc.Controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.view.RedirectView;

@Controller
public class ReController {
	//redirect prefix
	@RequestMapping("/one")
	public String one()
	{
		System.out.println("this is one handler");
		return "redirect:/enjoy ";
	}
	@RequestMapping("/enjoy")
	public String two()
	{
		System.out.println("this is second handler");
		return"";
	}

	////redirect view
	@RequestMapping("/three")
	public RedirectView three()
	{
		
		System.out.println("this is threee handler");
		RedirectView redirectview= new RedirectView();
		redirectview.setUrl("https://www.google.com");
		return redirectview;
	}
	@RequestMapping("/four")
	public String four()
	{
		System.out.println("this is four handler");
		return"";
	}
}
