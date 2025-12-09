create index halodb.idx_mir_dev_distrib_country_device_info_fk on
    halodb.mir_dev_distrib_country (
        mir_device_info_id
    );


-- sqlcl_snapshot {"hash":"76f7c51253d0dad3a036d77b5b63f851359218c5","type":"INDEX","name":"IDX_MIR_DEV_DISTRIB_COUNTRY_DEVICE_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_DISTRIB_COUNTRY_DEVICE_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_DISTRIB_COUNTRY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_DEVICE_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}