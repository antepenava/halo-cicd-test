create unique index halodb.idx_mir_device_info_gmdn_cts_ak on
    halodb.mir_device_info_gmdn_cts (
        gmdn_ct_id,
        gmdn_ct_code,
        mir_device_info_id
    );


-- sqlcl_snapshot {"hash":"ba19d4faa0fb9cc44c475d13d57403d6f32d1746","type":"INDEX","name":"IDX_MIR_DEVICE_INFO_GMDN_CTS_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEVICE_INFO_GMDN_CTS_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEVICE_INFO_GMDN_CTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GMDN_CT_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GMDN_CT_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MIR_DEVICE_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}