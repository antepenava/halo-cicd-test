create index halodb.idx_mfr_ref_multi_dev_admin_info_fk on
    halodb.mir_mfr_ref_multi_dev (
        mir_admin_info_id
    );


-- sqlcl_snapshot {"hash":"c7da0455c9a68778fd16e68ddef77c3b6f4bbc8f","type":"INDEX","name":"IDX_MFR_REF_MULTI_DEV_ADMIN_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MFR_REF_MULTI_DEV_ADMIN_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_REF_MULTI_DEV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}