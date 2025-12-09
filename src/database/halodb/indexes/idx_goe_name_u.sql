create index halodb.idx_goe_name_u on
    halodb.gom_orgentities ( upper(substr(orgentities_name, 1, 1500)) );


-- sqlcl_snapshot {"hash":"11056c6dff727cdd7968a20ea3356b1153f49a14","type":"INDEX","name":"IDX_GOE_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOE_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(SUBSTR(\"ORGENTITIES_NAME\",1,1500))</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}