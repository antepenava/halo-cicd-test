create index halodb.idx_gom_user_mfa_otp_entity_id on
    halodb.gom_user_mfa_otp (
        entity_id
    );


-- sqlcl_snapshot {"hash":"d92d60f75b0653e7788076688ff16eee6b689336","type":"INDEX","name":"IDX_GOM_USER_MFA_OTP_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_USER_MFA_OTP_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_MFA_OTP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}