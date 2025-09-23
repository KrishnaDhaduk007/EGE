import 'package:ege_main_app/customer/web_updated/c_web_widget/c_web_banner_ctegories.dart';
import 'package:get/get.dart';

class CCategoryController extends GetxController {
  var categories = <Category>[].obs;
  var searchText = ''.obs;
  var selectedIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCategories();
  }

  void selectCategory(int index) {
    selectedIndex.value = index;
  }

  void _loadCategories() {
    categories.value = [
      Category(
        title: 'Fresh Vegetables',
        images: [
          'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000'
          'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000'
          'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000'
          'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000'
        ],
        products: [
          {'name':'Carrots','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹40','mrp':'₹48','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Tomato','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹35','mrp':'₹42','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Curry leaves','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹20','mrp':'₹25','weight':'100g','offer':'20%\nOFF'},
          {'name':'Celery','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹30','mrp':'₹36','weight':'500g','offer':'10%\nOFF'},
          {'name':'Carrots','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹40','mrp':'₹48','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Tomato','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹35','mrp':'₹42','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Curry leaves','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹20','mrp':'₹25','weight':'100g','offer':'20%\nOFF'},
          {'name':'Celery','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹30','mrp':'₹36','weight':'500g','offer':'10%\nOFF'},
          {'name':'Carrots','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹40','mrp':'₹48','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Tomato','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹35','mrp':'₹42','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Curry leaves','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹20','mrp':'₹25','weight':'100g','offer':'20%\nOFF'},
          {'name':'Celery','image':'https://plus.unsplash.com/premium_photo-1661811820259-2575b82101bf?fm=jpg&q=60&w=3000','price':'₹30','mrp':'₹36','weight':'500g','offer':'10%\nOFF'},
        ],
      ),
      Category(
        title: 'Mangoes & Melons',
        images: [
          'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg'
          'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg'
          'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg'
          'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg'
        ],
        products: [
          {'name':'Mango','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹150','mrp':'₹180','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Watermelon','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹50','mrp':'₹60','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Papaya','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹80','mrp':'₹100','weight':'1kg','offer':'20%\nOFF'},
          {'name':'Muskmelon','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹90','mrp':'₹110','weight':'1kg','offer':'15%\nOFF'},  {'name':'Mango','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹150','mrp':'₹180','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Watermelon','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹50','mrp':'₹60','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Papaya','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹80','mrp':'₹100','weight':'1kg','offer':'20%\nOFF'},
          {'name':'Muskmelon','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹90','mrp':'₹110','weight':'1kg','offer':'15%\nOFF'},  {'name':'Mango','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹150','mrp':'₹180','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Watermelon','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹50','mrp':'₹60','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Papaya','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹80','mrp':'₹100','weight':'1kg','offer':'20%\nOFF'},
          {'name':'Muskmelon','image':'https://www.shutterstock.com/image-photo/mango-watermelon-260nw-747095803.jpg','price':'₹90','mrp':'₹110','weight':'1kg','offer':'15%\nOFF'},
        ],
      ),
      Category(
        title: 'Fresh Fruits',
        images: [
          'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec='
          'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec='
          'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec='
          'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec='
        ],
        products: [
          {'name':'Apple','image' :'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹120','mrp':'₹150','weight':'1kg','offer':'20%\nOFF'},
          {'name':'Banana','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=' ,'price':'₹60','mrp':'₹70','weight':'1 Dozen','offer':'15%\nOFF'},
          {'name':'Grapes','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹90','mrp':'₹100','weight':'500g','offer':'10%\nOFF'},
          {'name':'Orange','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹70','mrp':'₹80','weight':'1kg','offer':'10%\nOFF'},
 {'name':'Apple','image' :'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹120','mrp':'₹150','weight':'1kg','offer':'20%\nOFF'},
          {'name':'Banana','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=' ,'price':'₹60','mrp':'₹70','weight':'1 Dozen','offer':'15%\nOFF'},
          {'name':'Grapes','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹90','mrp':'₹100','weight':'500g','offer':'10%\nOFF'},
          {'name':'Orange','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹70','mrp':'₹80','weight':'1kg','offer':'10%\nOFF'},
 {'name':'Apple','image' :'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹120','mrp':'₹150','weight':'1kg','offer':'20%\nOFF'},
          {'name':'Banana','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=' ,'price':'₹60','mrp':'₹70','weight':'1 Dozen','offer':'15%\nOFF'},
          {'name':'Grapes','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹90','mrp':'₹100','weight':'500g','offer':'10%\nOFF'},
          {'name':'Orange','image':'https://media.istockphoto.com/id/1157804707/photo/still-life-with-bowl-of-fresh-fruits.jpg?s=612x612&w=0&k=20&c=RYi4NHFoRlFAheVX-mL-09goFZQIu33Yna1MGPxfmec=','price':'₹70','mrp':'₹80','weight':'1kg','offer':'10%\nOFF'},
        ],
      ),
      Category(
        title: 'Exotics & Premium',
        images: [
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120'
        ],
        products: [
          {'name':'Dragon Fruit','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹250','mrp':'₹300','weight':'500g','offer':'15%\nOFF'},
          {'name':'Kiwi','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹200','mrp':'₹230','weight':'500g','offer':'10%\nOFF'},
          {'name':'Pomegranate','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹150','mrp':'₹180','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Blueberry','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹300','mrp':'₹350','weight':'200g','offer':'20%\nOFF'},
  {'name':'Dragon Fruit','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹250','mrp':'₹300','weight':'500g','offer':'15%\nOFF'},
          {'name':'Kiwi','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹200','mrp':'₹230','weight':'500g','offer':'10%\nOFF'},
          {'name':'Pomegranate','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹150','mrp':'₹180','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Blueberry','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹300','mrp':'₹350','weight':'200g','offer':'20%\nOFF'},
  {'name':'Dragon Fruit','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹250','mrp':'₹300','weight':'500g','offer':'15%\nOFF'},
          {'name':'Kiwi','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹200','mrp':'₹230','weight':'500g','offer':'10%\nOFF'},
          {'name':'Pomegranate','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹150','mrp':'₹180','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Blueberry','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROgRYwIjloTb-dhOlJo7mfeMNh3ztvPPnWhS2ZHrd-ww&s&ec=73068120','price':'₹300','mrp':'₹350','weight':'200g','offer':'20%\nOFF'},
        ],
      ),
      Category(
        title: 'Leafy, Herbs & Seasonings',
        images: [
          'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528'
          'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528'
          'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528'
          'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528'
        ],
        products: [
          {'name':'Spinach','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹30','mrp':'₹35','weight':'250g','offer':'10%\nOFF'},
          {'name':'Coriander','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹20','mrp':'₹25','weight':'100g','offer':'15%\nOFF'},
          {'name':'Mint','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹15','mrp':'₹20','weight':'100g','offer':'20%\nOFF'},
          {'name':'Basil','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹25','mrp':'₹30','weight':'100g','offer':'10%\nOFF'},
          {'name':'Spinach','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹30','mrp':'₹35','weight':'250g','offer':'10%\nOFF'},
          {'name':'Coriander','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹20','mrp':'₹25','weight':'100g','offer':'15%\nOFF'},
          {'name':'Mint','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹15','mrp':'₹20','weight':'100g','offer':'20%\nOFF'},
          {'name':'Basil','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹25','mrp':'₹30','weight':'100g','offer':'10%\nOFF'},
          {'name':'Spinach','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹30','mrp':'₹35','weight':'250g','offer':'10%\nOFF'},
          {'name':'Coriander','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹20','mrp':'₹25','weight':'100g','offer':'15%\nOFF'},
          {'name':'Mint','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹15','mrp':'₹20','weight':'100g','offer':'20%\nOFF'},
          {'name':'Basil','image':'https://i0.wp.com/images-prod.healthline.com/hlcmsresource/images/topic_centers/Food-Nutrition/1296x728_Green_Beans_Nutrition_Facts_and_Health_Benefits-IMAGE_1.jpg?w=1155&h=1528','price':'₹25','mrp':'₹30','weight':'100g','offer':'10%\nOFF'},
        ],
      ),
      Category(
        title: 'Dairy & Milk Products',
        images: [
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120'
        ],
        products: [
          {'name':'Milk','image':  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹50','mrp':'₹55','weight':'1L','offer':'10%\nOFF'},
          {'name':'Cheese','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹200','mrp':'₹230','weight':'200g','offer':'15%\nOFF'},
          {'name':'Butter','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹120','mrp':'₹150','weight':'100g','offer':'20%\nOFF'},
          {'name':'Curd','image':  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹40','mrp':'₹50','weight':'500g','offer':'10%\nOFF'},
         {'name':'Milk','image':  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹50','mrp':'₹55','weight':'1L','offer':'10%\nOFF'},
          {'name':'Cheese','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹200','mrp':'₹230','weight':'200g','offer':'15%\nOFF'},
          {'name':'Butter','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹120','mrp':'₹150','weight':'100g','offer':'20%\nOFF'},
          {'name':'Curd','image':  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹40','mrp':'₹50','weight':'500g','offer':'10%\nOFF'},
         {'name':'Milk','image':  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹50','mrp':'₹55','weight':'1L','offer':'10%\nOFF'},
          {'name':'Cheese','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹200','mrp':'₹230','weight':'200g','offer':'15%\nOFF'},
          {'name':'Butter','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹120','mrp':'₹150','weight':'100g','offer':'20%\nOFF'},
          {'name':'Curd','image':  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCYc-Kei0yFNjLN0_9YPRKKLKu7VqdevcoB2vIKwPSUw&s&ec=73068120','price':'₹40','mrp':'₹50','weight':'500g','offer':'10%\nOFF'},
        ],
      ),
      Category(
        title: 'Bakery & Breads',
        images: [
          'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8='
          'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8='
          'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8='
          'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8='
        ],
        products: [
          {'name':'Bread','image':    'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹40','mrp':'₹50','weight':'1 Loaf','offer':'10%\nOFF'},
          {'name':'Buns','image':     'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹30','mrp':'₹35','weight':'4 pcs','offer':'15%\nOFF'},
          {'name':'Croissant','image':'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹50','mrp':'₹60','weight':'1 pcs','offer':'10%\nOFF'},
          {'name':'Muffin','image':   'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹60','mrp':'₹70','weight':'1 pcs','offer':'20%\nOFF'},
        {'name':'Bread','image':    'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹40','mrp':'₹50','weight':'1 Loaf','offer':'10%\nOFF'},
          {'name':'Buns','image':     'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹30','mrp':'₹35','weight':'4 pcs','offer':'15%\nOFF'},
          {'name':'Croissant','image':'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹50','mrp':'₹60','weight':'1 pcs','offer':'10%\nOFF'},
          {'name':'Muffin','image':   'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹60','mrp':'₹70','weight':'1 pcs','offer':'20%\nOFF'},
        {'name':'Bread','image':    'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹40','mrp':'₹50','weight':'1 Loaf','offer':'10%\nOFF'},
          {'name':'Buns','image':     'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹30','mrp':'₹35','weight':'4 pcs','offer':'15%\nOFF'},
          {'name':'Croissant','image':'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹50','mrp':'₹60','weight':'1 pcs','offer':'10%\nOFF'},
          {'name':'Muffin','image':   'https://media.istockphoto.com/id/496564915/photo/bread-and-buns.jpg?s=612x612&w=0&k=20&c=qkmz5pViJ-4T5PLSLYRjmp_HAZ5-VAcar4zaZ-rzMA8=','price':'₹60','mrp':'₹70','weight':'1 pcs','offer':'20%\nOFF'},
        ],
      ),
      Category(
        title: 'Meat & Seafood',
        images: [
          'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80'
          'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80'
          'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80'
          'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80'
        ],
        products: [
          {'name':'Chicken','image':'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹250','mrp':'₹300','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Fish','image':   'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹300','mrp':'₹350','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Prawns','image': 'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹400','mrp':'₹450','weight':'500g','offer':'20%\nOFF'},
          {'name':'Mutton','image': 'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹500','mrp':'₹550','weight':'1kg','offer':'15%\nOFF'},
           {'name':'Chicken','image':'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹250','mrp':'₹300','weight':'1kg','offer':'15%\nOFF'},
           {'name':'Chicken','image':'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹250','mrp':'₹300','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Fish','image':   'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹300','mrp':'₹350','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Prawns','image': 'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹400','mrp':'₹450','weight':'500g','offer':'20%\nOFF'},
          {'name':'Mutton','image': 'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹500','mrp':'₹550','weight':'1kg','offer':'15%\nOFF'},
     {'name':'Chicken','image':'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹250','mrp':'₹300','weight':'1kg','offer':'15%\nOFF'},
           {'name':'Chicken','image':'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹250','mrp':'₹300','weight':'1kg','offer':'15%\nOFF'},
          {'name':'Fish','image':   'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹300','mrp':'₹350','weight':'1kg','offer':'10%\nOFF'},
          {'name':'Prawns','image': 'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹400','mrp':'₹450','weight':'500g','offer':'20%\nOFF'},
          {'name':'Mutton','image': 'https://img.freepik.com/free-photo/fried-meat-served-with-grilled-vegetables-onion-rosemary-sprig_141793-742.jpg?semt=ais_incoming&w=740&q=80','price':'₹500','mrp':'₹550','weight':'1kg','offer':'15%\nOFF'},
        ],
      ),
      Category(
        title: 'Beverages & Juices',
        images: [
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s'
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s'
        ],
        products: [
          {'name':'Orange Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹60','mrp':'₹70','weight':'500ml','offer':'10%\nOFF'},
          {'name':'Apple Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹70','mrp':'₹80','weight':'500ml','offer':'15%\nOFF'},
          {'name':'Mango Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹80','mrp':'₹90','weight':'500ml','offer':'20%\nOFF'},
          {'name':'Pineapple Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹90','mrp':'₹100','weight':'500ml','offer':'10%\nOFF'},
    {'name':'Orange Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹60','mrp':'₹70','weight':'500ml','offer':'10%\nOFF'},
          {'name':'Apple Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹70','mrp':'₹80','weight':'500ml','offer':'15%\nOFF'},
          {'name':'Mango Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹80','mrp':'₹90','weight':'500ml','offer':'20%\nOFF'},
          {'name':'Pineapple Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹90','mrp':'₹100','weight':'500ml','offer':'10%\nOFF'},
    {'name':'Orange Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹60','mrp':'₹70','weight':'500ml','offer':'10%\nOFF'},
          {'name':'Apple Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹70','mrp':'₹80','weight':'500ml','offer':'15%\nOFF'},
          {'name':'Mango Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹80','mrp':'₹90','weight':'500ml','offer':'20%\nOFF'},
          {'name':'Pineapple Juice','image':'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgKkQ5BD_Ltc_YPCwpDsMg6psbASSoKme1QA&s','price':'₹90','mrp':'₹100','weight':'500ml','offer':'10%\nOFF'},
        ],
      ),
    ];
  }

  void updateSearch(String value) {
    searchText.value = value;
  }
}