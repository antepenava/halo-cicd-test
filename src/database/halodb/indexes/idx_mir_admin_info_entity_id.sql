create index halodb.idx_mir_admin_info_entity_id on
    halodb.mir_admin_info (
        entity_id
    );


-- sqlcl_snapshot {"hash":"0667e2d1c869aea001df60e1117a642600190c90","type":"INDEX","name":"IDX_MIR_ADMIN_INFO_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_ADMIN_INFO_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_ADMIN_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}