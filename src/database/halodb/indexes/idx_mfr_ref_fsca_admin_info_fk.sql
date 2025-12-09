create index halodb.idx_mfr_ref_fsca_admin_info_fk on
    halodb.mir_mfr_ref_fsca (
        mir_admin_info_id
    );


-- sqlcl_snapshot {"hash":"ad8d18c54ea2d9caf072bcb10bbd55925c0d5e9b","type":"INDEX","name":"IDX_MFR_REF_FSCA_ADMIN_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MFR_REF_FSCA_ADMIN_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_REF_FSCA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}