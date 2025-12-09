create index halodb.idx_gom_process_master_link_gom_rca_capa_fk on
    halodb.gom_rca_capa (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"a6a62ab484f055aa943a5805213b02c09fcf9ff1","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_LINK_GOM_RCA_CAPA_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_LINK_GOM_RCA_CAPA_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RCA_CAPA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}