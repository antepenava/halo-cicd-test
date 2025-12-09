create index halodb.idx_gom_dev_mfr_inv_code_choice_parent_fk on
    halodb.gom_dev_mfr_inv_code_choice (
        gom_dev_mfr_inv_id
    );


-- sqlcl_snapshot {"hash":"e23759e7459bdc2307e15fe69d7d133da5fa5094","type":"INDEX","name":"IDX_GOM_DEV_MFR_INV_CODE_CHOICE_PARENT_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_MFR_INV_CODE_CHOICE_PARENT_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_MFR_INV_CODE_CHOICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DEV_MFR_INV_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}