create index halodb.idx_gom_dev_mfr_inv_code_choice_last_modified_date on
    halodb.gom_dev_mfr_inv_code_choice (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"c594a7bf7a23d529f63781f9b6613fbed163fc05","type":"INDEX","name":"IDX_GOM_DEV_MFR_INV_CODE_CHOICE_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_MFR_INV_CODE_CHOICE_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_MFR_INV_CODE_CHOICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}