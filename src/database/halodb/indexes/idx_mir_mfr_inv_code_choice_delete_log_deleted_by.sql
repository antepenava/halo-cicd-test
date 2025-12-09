create index halodb.idx_mir_mfr_inv_code_choice_delete_log_deleted_by on
    halodb.mir_mfr_inv_code_choice_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"1ee69b9693ef0d8da77622006063904f78f937cf","type":"INDEX","name":"IDX_MIR_MFR_INV_CODE_CHOICE_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INV_CODE_CHOICE_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INV_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}