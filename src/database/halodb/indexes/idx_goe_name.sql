create index halodb.idx_goe_name on
    halodb.gom_orgentities ( substr(orgentities_name, 1, 1500) );


-- sqlcl_snapshot {"hash":"268ce0b518684404f1dbb8f5bcc3f47980a8f70e","type":"INDEX","name":"IDX_GOE_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOE_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ORGENTITIES</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SUBSTR(\"ORGENTITIES_NAME\",1,1500)</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}