export default class LoginPage {
    private Elements = {
        usernameInput: "//input[@name='username']",
        passwordInput: "//input[@name='password']",
        loginBtn: "@submit"
    }

    async navigateToOrangePage() {
        await global.page.goto(process.env.BASEURL);
        await global.page.waitForSelector(this.Elements.usernameInput);
    }

    async login(user: string, password: string) {
        await global.page.waitForSelector(this.Elements.usernameInput);
        await global.page.type(this.Elements.usernameInput, user);
        await global.page.type(this.Elements.passwordInput, password)
        await global.page.click('#submit');
    }
}