create index halodb.gom_user_other_org_user_idx on
    halodb.gom_user_other_organizations (
        user_id
    );


-- sqlcl_snapshot {"hash":"2f8896df67383bfc3f656430ec430b5ff4151bcd","type":"INDEX","name":"GOM_USER_OTHER_ORG_USER_IDX","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_USER_OTHER_ORG_USER_IDX</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_OTHER_ORGANIZATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}