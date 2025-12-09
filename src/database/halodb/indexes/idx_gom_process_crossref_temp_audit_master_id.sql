create index halodb.idx_gom_process_crossref_temp_audit_master_id on
    halodb.gom_process_crossref_temp_audit (
        master_id
    );


-- sqlcl_snapshot {"hash":"973c44cf4357e4c05f295dbb340d8cba2eef5385","type":"INDEX","name":"IDX_GOM_PROCESS_CROSSREF_TEMP_AUDIT_MASTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_CROSSREF_TEMP_AUDIT_MASTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_CROSSREF_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}