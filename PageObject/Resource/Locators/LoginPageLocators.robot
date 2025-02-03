*** Variables ***
${URL}                  https://lab.connect247.vn/ucrm-ver3/dashboard
${BtnLoginOutSide}      //*[@id='root']/div[2]/div/div/div[2]/div/button
${EmaiLogin}            id:basic_email
${Pwdlogin}             id:basic_pass
${Clickbtnlogin}        //*[@id='basic']/div[3]/div/div/div/div/button

${Noti_Fail}            //div[contains(@class, 'ant-notification-notice-description') and contains(text(), 'Username or password incorrect. Please check again')]
${Logo_CRM}             //img[@alt='logo']

# Settings user
${URLSettingsUsers}          https://lab.connect247.vn/ucrm-ver3/users
${btnAddUser}                //*[@id="root"]/section/section/section/main/div/div[1]/div[2]/button[2]