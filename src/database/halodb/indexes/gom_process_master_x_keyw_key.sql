create index halodb.gom_process_master_x_keyw_key on
    halodb.gom_process_master_x_keywords (
        keyword
    );


-- sqlcl_snapshot {"hash":"840318b9236566dc3f8924b0f6ecfba3d659b3c3","type":"INDEX","name":"GOM_PROCESS_MASTER_X_KEYW_KEY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_X_KEYW_KEY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_X_KEYWORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>KEYWORD</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}