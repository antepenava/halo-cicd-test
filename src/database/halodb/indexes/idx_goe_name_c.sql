create index halodb.idx_goe_name_c on
    halodb.gom_orgentities ( substr(orgentities_name_cleaned, 1, 1500) );


-- sqlcl_snapshot {"hash":"2d150378d11219b3159ee2cab96e806d4fd1f080","type":"INDEX","name":"IDX_GOE_NAME_C","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOE_NAME_C</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTR(\"ORGENTITIES_NAME_CLEANED\",1,1500)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}