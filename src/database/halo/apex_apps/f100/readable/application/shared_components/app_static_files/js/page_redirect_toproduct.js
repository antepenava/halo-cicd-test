function redirectToPage(parameters, pageId){
  console.log(parameters)
  vUrl = apex.util.makeApplicationUrl({
    pageId:pageId, 
    itemNames:Object.keys(parameters), 
    itemValues:Object.values(parameters),
    clearCache:'RIR'
  });
  console.log(vUrl);
  apex.server.process(    
    'PREPARE_REDIRECT_URL',
    {x01: decodeURIComponent(vUrl)},
    {success: function (pData) {    
    	console.log(pData)       
            apex.navigation.redirect(pData);
        },
        dataType: "text"                     
    }
  );
}


