create index halodb.idx_mpd_pi_name_variation_display on
    halodb.mpd_pi (
        product_name_variation_display
    );


-- sqlcl_snapshot {"hash":"fba5cf2bcb8826206ab7cf9c98fb7b75a7bee166","type":"INDEX","name":"IDX_MPD_PI_NAME_VARIATION_DISPLAY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_NAME_VARIATION_DISPLAY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_NAME_VARIATION_DISPLAY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}