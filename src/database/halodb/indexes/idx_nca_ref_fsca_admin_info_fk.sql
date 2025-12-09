create index halodb.idx_nca_ref_fsca_admin_info_fk on
    halodb.mir_nca_ref_fsca (
        mir_admin_info_id
    );


-- sqlcl_snapshot {"hash":"2c57099ec0755a3d576614edc680edf90a747e98","type":"INDEX","name":"IDX_NCA_REF_FSCA_ADMIN_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_NCA_REF_FSCA_ADMIN_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_FSCA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}