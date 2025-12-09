create index halodb.idx_goe_name_c_u on
    halodb.gom_orgentities ( upper(substr(orgentities_name_cleaned, 1, 1500)) );


-- sqlcl_snapshot {"hash":"954ffcb8f23ee44273f23e5be0d4b4388fdac9dc","type":"INDEX","name":"IDX_GOE_NAME_C_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOE_NAME_C_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(SUBSTR(\"ORGENTITIES_NAME_CLEANED\",1,1500))</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}