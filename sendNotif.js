const axios = require('axios');

const token = "ya29.c.c0ASRK0Gbo-Pmc-6Ic-xR9G66z_rsLDCCY8pLWBg8yuzz1pIYgQlUJR6Z9bY9H1-A1xtkZ8urhOu75hSCOL_-g23ff3tFfse-2z-E9Z6VvWHhcdX1yDwjcvuNmq2lL9WKKOYzCdiJZqrYXv_BDnOMwLBbP6UXJ28DsQyzcaAV1vrP4z_gq_sEt9GQNzBuTCWX0y3Ob-BNZ2F_WxsCdgbANSU_8Ypsyj3pNZza3fpV9O7TEs4Lz00t1FV8jy1HWoW2eERY_HlN_wFe2dSB4HXpStKREZbFZQ2r94K1aZ9fe8-4N8NroibO3QPdu9g-eakB3rQNLoaLAkU7G9LKY2WHLUaR-nL_sNeVce2FPszj7dDFGtBP4VxSA7-eTG385Pl8FSOqZXiedY5F-ks7exJiivSzhaqnrUYVn4xFgj4m535Sz7gIBpYJt55vj2-9-d7s-4p5vZWMmnVeVj6rjk4vtnybrSci7xkWnR8xfiaRUoBkxVSsomo0e66V4oy3e7ddfVOWuel_eiSswc7Iczcbug2xW_YcgeQ0xkx5zO2v41oVvd3p0MVd4u3Iffx6uVlcY_b3oIB1SnXrYMYSynOupnwSB7rU3zUp3dcM7m8j1mldIr7zafXqqgxmke66c49ukcaJ9vU5WewSVOB0sYMOzR1ufuo6Rpbz21zgJvyUzb0kbvUV3UrktBM3R139W9eJvm06fJeM2cq52ROk1hhvygUYyqbt1qwUbm1RtdMlM_RyZYg2iVpwkmySamJSMje3gS0pobcjVr7xpb6WcI4YOoU7j3pWiidwWktWqrlk5IdbafSOd7YjoaX8gn91SUwfViFhh54xIk_5IS_2c01VXoXrSocUZW53IVkZyUoVlwJxj41-2gevtabFsr3BIFvM-OWmZdjuR-fOao9SRJIeq1nluxzjwQx0_knjzSgzwkrYZVn2babnlse8djZYb1OS0rbs0_hQMSoqtd8UYen-OQdoOwfzhenvuovyc4Jdwk09o18F0xMIt6Vz";
const url = "https://fcm.googleapis.com/v1/projects/recepies-notification/messages:send";

const message = {
    message:{
        topic: "all",
        notification: {
            title: "Broadcast Notification",
            body: "This is a broadcast notification to all users subscribed to the topic."
        },
        data: { 
            type: "normal", 
            customKey: "customValue"
        }
        
    },
    
};

const headers = {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json'
}

axios.post(url, message, {headers}).then(response => {
    console.log('Notification sent successfully:', response.data);
}).catch(error => {
    console.error('Error sending notification:', error.response ? error.response.data : error.message);
});