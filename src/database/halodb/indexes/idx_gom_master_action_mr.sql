create index halodb.idx_gom_master_action_mr on
    halodb.gom_master_action (
        master_id
    );


-- sqlcl_snapshot {"hash":"386409d1c9039b951999f672ad7b10ec86864019","type":"INDEX","name":"IDX_GOM_MASTER_ACTION_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MASTER_ACTION_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MASTER_ACTION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}