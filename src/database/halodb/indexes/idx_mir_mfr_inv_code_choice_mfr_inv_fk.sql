create index halodb.idx_mir_mfr_inv_code_choice_mfr_inv_fk on
    halodb.mir_mfr_inv_code_choice (
        mir_mfr_investigation_id
    );


-- sqlcl_snapshot {"hash":"4da203aa260489fbb66dc3460c17c4373c97594c","type":"INDEX","name":"IDX_MIR_MFR_INV_CODE_CHOICE_MFR_INV_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INV_CODE_CHOICE_MFR_INV_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INV_CODE_CHOICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_MFR_INVESTIGATION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}