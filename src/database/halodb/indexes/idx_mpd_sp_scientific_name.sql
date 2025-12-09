create index halodb.idx_mpd_sp_scientific_name on
    halodb.mpd_sp ( substr(scientific_name, 1, 1500) );


-- sqlcl_snapshot {"hash":"8dac8acc985ef49d3001750b17bae1da84e014f4","type":"INDEX","name":"IDX_MPD_SP_SCIENTIFIC_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_SCIENTIFIC_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTR(\"SCIENTIFIC_NAME\",1,1500)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}