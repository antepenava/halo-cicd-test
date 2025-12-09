create index halodb.gom_user_other_org_idx1 on
    halodb.gom_user_other_organizations (
        orgentity_id
    );


-- sqlcl_snapshot {"hash":"7d2e173a6f3910b96bffa83fd13e7009c46366ae","type":"INDEX","name":"GOM_USER_OTHER_ORG_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_USER_OTHER_ORG_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_USER_OTHER_ORGANIZATIONS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ORGENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}