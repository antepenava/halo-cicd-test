create index halodb.idx_mir_dev_ukab_id_num_last_modified_date on
    halodb.mir_dev_ukab_id_num (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"0b9ab9d4765b1f10338318ac31686f1d45aead25","type":"INDEX","name":"IDX_MIR_DEV_UKAB_ID_NUM_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_UKAB_ID_NUM_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_ID_NUM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}