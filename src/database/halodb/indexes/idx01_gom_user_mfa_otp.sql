create index halodb.idx01_gom_user_mfa_otp on
    halodb.gom_user_mfa_otp (
        user_login_id
    );


-- sqlcl_snapshot {"hash":"0b41925768fc6b555b3be7cb6e99bb4f17e1b27d","type":"INDEX","name":"IDX01_GOM_USER_MFA_OTP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX01_GOM_USER_MFA_OTP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_MFA_OTP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USER_LOGIN_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}