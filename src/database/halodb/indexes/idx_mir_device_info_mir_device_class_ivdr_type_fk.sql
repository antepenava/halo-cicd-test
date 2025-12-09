create index halodb.idx_mir_device_info_mir_device_class_ivdr_type_fk on
    halodb.mir_device_info (
        mir_device_class_ivdr_id
    );


-- sqlcl_snapshot {"hash":"3bc7ff303550b1f1ec2edb3c360b793f676de1e5","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_MIR_DEVICE_CLASS_IVDR_TYPE_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_MIR_DEVICE_CLASS_IVDR_TYPE_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_DEVICE_CLASS_IVDR_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}