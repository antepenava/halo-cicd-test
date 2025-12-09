create index halodb.idx_mpd_pi_product_type_fk on
    halodb.mpd_pi (
        product_type_id
    );


-- sqlcl_snapshot {"hash":"3bec4ccd641e564f016d592ea76d8448a81435c0","type":"INDEX","name":"IDX_MPD_PI_PRODUCT_TYPE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_PRODUCT_TYPE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_TYPE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}