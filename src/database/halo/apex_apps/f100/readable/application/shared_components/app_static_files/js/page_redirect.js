function tabItemClicked(item){
    item.browserEvent.preventDefault();
    let url_to_go = item.affectedElements.attr('href');
   
    apex.server.process ( "ASSIGN_NEXT_URL", 
        {x01:"SET",x02:url_to_go}, 
        {dataType: 'text',success: function (rData) {
            let link_starts_with = url_to_go.substring(0, 10);
            if (link_starts_with == "javascript"){
		apex.submit({
			request:"SAVE",
		});
            } else {
            	apex.submit({
			request:"SAVE_CONTINUE",
		});
            }
        
        }} );
	
}
function redirectToAssignedUrl(){
	
    apex.server.process ( "ASSIGN_NEXT_URL", 
    {x01:"GET"}, 
    {
        dataType: 'text',
        success: function (v_assigned_url) {      
       		
            if (typeof(v_assigned_url) !== "undefined" && v_assigned_url !== null){
				
                apex.server.process ( "ASSIGN_NEXT_URL", 
                {x01:"CLEAR"}, 
                {dataType: 'text',success: function () {
	                let link_starts_with = v_assigned_url.substring(0, 10);
					
	                if (link_starts_with == "javascript"){

						
	                	eval(v_assigned_url);
	                } else {
						
	                	$('[href="'+v_assigned_url+'"]').trigger('click')
	                }
                }} );
                
            }
        },
    });
}


