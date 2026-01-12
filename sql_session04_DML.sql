-- insert dữ liệu vào bảng categories
select * from categories;

insert into categories(cate_name,cate_image,description,status) values
('Điện tử','dientu.jpg','Hàng hoá điện tử',true),
('Điện lạnh','dienlanh.jpg','Hàng hoá điện lạnh',true),
('Điện dân dụng','diendandung.jpg','Hàng hoá điện dung dụng',true),
('Thời trang nam','thoitrangnam.jpg','Hàng hoá thời trang nam',true);

-- insert dữ liệu producers
select * from producers;
insert into producers(producer_id, producer_name, address, phone,representative, email, status) values
('p01','Toshiba','Nhật Bản','091321324','Nguyễn Văn Dũng','toshiba@gmail.com',true),
('p02','Sam Sung','Thái Nguyên','093234334','Trần Tiến Đạt','samsung@gmail.com',true),
('p03','Hoàng Hà','Hà Nội','0954556436','Lê Văn Cường','hoangha@gmail.com',true),
('p04','Việt Tiến','Hà Nội','0954634577','Nguyễn Văn Nam','viettien@gmail.com',true);

insert into producers(producer_id, producer_name, address, phone,representative, email, status) values
('p05','Rạng Đông','Hà Nội - Việt Nam','091323255','Nguyễn Văn Quân','rangdong@gmail.com',true);

-- update dữ liệu bảng producers
update producers set representative = 'Tokobuki' where producer_id = 'p01';

delete from producers;
-- delete theo điều kiện
delete from producers where address like '%Hà Nội';

-- select đổi tên cột
select producer_id as "Mã nhà sản xuất", producer_name as "Tên nhà sản xuất", address as "Địa chỉ",
phone as "Số đt", representative as "Người đại diện", email as "Hòm thư", status as "Trạng thái"
from producers;

-- Hiển thị tổng số danh mục đang hoạt động
select count(*) as "Tổng số danh mục" from categories where status=true;

-- Phân trang dữ liệu nhờ limit và offset
select * from categories limit 2 offset 2;

-- Viết câu truy vấn lẫy dữ liệu từ bảng producers trang 5, 8 dữ liệu / trang
select * from producers limit 8 offset 32;   -- Nhớ công thức: offset = (page-1)*item_per_page

-- Hiển thị các danh mục đang có sản phẩm được bán?
select * from categories where cate_id in (select distinct cate_id from products);

-- insert dl products
select * from products;
insert into products(prod_name,cate_id,producer_id) values
('Máy tính Dell core i7',1,'p01'),
('Máy tính Dell core i5',1,'p01'),
('Máy tính Dell core i3',1,'p01'),
('Tủ lạnh 120 lít',2,'p02'),
('Tủ lạnh 150 lít',2,'p02'),
('Tủ lạnh 180 lít',2,'p02'),
('Tủ lạnh 210 lít',2,'p02'),
('Bóng đèn huỳnh quang',3,'p05'),
('Bóng đèn âm trần',3,'p05');

insert into products(prod_name,cate_id) values
('Máy bơm',3);

insert into products(prod_name,producer_id) values
('Máy khoan','p05');

select * from products;

-- sử dụng null
select * from products where producer_id is null or cate_id is null or prod_name is null;

-- sử dụng order by
select * from products where producer_id is null or cate_id is null or prod_name is null
order by prod_name desc;  -- asc: ascending (tăng dần);  desc: descending (giảm dần)))

-- Hiển thị những nhà sản xuất không phải ở Hà Nội 
update producers set address = 'Hà Nội' where producer_id = 'p05';

select * from producers where address <> 'Hà Nội';

select * from producers where address ='Hà Nội';

insert into producers(producer_id, producer_name, address, phone,representative, email, status) values
('p06','Vinfast','Hà Nội','082355565','Phạm Nhật Vượng','vinfast@gmail.com',false);

-- Sử dụng toán tử not
-- Hiển thị những nhà cung cấp không nhập hàng nữa
select * from producers where not status = true;

-- Sử dụng ilike - Hiển thị các nhà sản xuất ở Hà Nội
select * from producers where address ilike '%Hà Nội%';


