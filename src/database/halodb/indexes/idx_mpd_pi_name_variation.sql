create index halodb.idx_mpd_pi_name_variation on
    halodb.mpd_pi (
        product_name_variation
    );


-- sqlcl_snapshot {"hash":"22de7c4f1b1804d6f65bdb667848adc3c56dcca1","type":"INDEX","name":"IDX_MPD_PI_NAME_VARIATION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_NAME_VARIATION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_NAME_VARIATION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}