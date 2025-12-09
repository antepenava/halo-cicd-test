create index halodb.idx_mpd_substance_name_u on
    halodb.mpd_substance_name ( upper(substance_name) );


-- sqlcl_snapshot {"hash":"c349443c07069b40c738b765ff19d06a5eec6f06","type":"INDEX","name":"IDX_MPD_SUBSTANCE_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_NAME</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SUBSTANCE_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}