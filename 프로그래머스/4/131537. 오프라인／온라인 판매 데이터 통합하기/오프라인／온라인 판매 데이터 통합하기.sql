SELECT onS.sales_date, onS.product_id, onS.user_id, onS.sales_amount
from online_sale as onS
left join offline_sale as offS
on onS.product_id = offS.product_id
where onS.sales_date between '2022-03-01' and '2022-03-31'

union

SELECT offS.sales_date, offS.product_id, NULL as user_id, offS.sales_amount
from online_sale as onS
right join offline_sale as offS
on onS.product_id = offS.product_id
where offS.sales_date between '2022-03-01' and '2022-03-31'

order by sales_date, product_id, user_id;