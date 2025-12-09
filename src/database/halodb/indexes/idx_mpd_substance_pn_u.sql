create index halodb.idx_mpd_substance_pn_u on
    halodb.mpd_substance ( upper(substance_preferred_name) );


-- sqlcl_snapshot {"hash":"5ac7716d976adc6448b423e0ad0e9d96d93ce0e5","type":"INDEX","name":"IDX_MPD_SUBSTANCE_PN_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_PN_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"SUBSTANCE_PREFERRED_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}