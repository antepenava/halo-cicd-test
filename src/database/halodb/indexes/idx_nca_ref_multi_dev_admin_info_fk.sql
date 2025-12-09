create index halodb.idx_nca_ref_multi_dev_admin_info_fk on
    halodb.mir_nca_ref_multi_dev (
        mir_admin_info_id
    );


-- sqlcl_snapshot {"hash":"5e0156ee02b3f15475b5fb7dd40bbc38b70185af","type":"INDEX","name":"IDX_NCA_REF_MULTI_DEV_ADMIN_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_NCA_REF_MULTI_DEV_ADMIN_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_MULTI_DEV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}