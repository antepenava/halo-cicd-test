create index halodb.idx_mir_ukab_cert_num_2_device_info_fk on
    halodb.mir_dev_ukab_cert_num (
        mir_device_info_id
    );


-- sqlcl_snapshot {"hash":"cbfa8fc1b983c78e562e4af6421d928d88eaaaa2","type":"INDEX","name":"IDX_MIR_UKAB_CERT_NUM_2_DEVICE_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_UKAB_CERT_NUM_2_DEVICE_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_UKAB_CERT_NUM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_DEVICE_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}