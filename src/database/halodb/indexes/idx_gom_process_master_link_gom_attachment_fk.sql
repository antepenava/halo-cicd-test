create index halodb.idx_gom_process_master_link_gom_attachment_fk on
    halodb.gom_attachment (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"7ebe3ed6fb00d6691eb5e6f96b8eeb0a669d4f72","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_LINK_GOM_ATTACHMENT_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_LINK_GOM_ATTACHMENT_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_ATTACHMENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}