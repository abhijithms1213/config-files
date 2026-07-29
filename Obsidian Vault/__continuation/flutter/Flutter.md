### **Date: 21/07/2026**
---- 
- dart uses static type checking and run tym type checking
- coz to ensure variable's value always match to the *static type* of that variable
	- eg
```dart
	var nums = 2; // it actually will be number as static type
	int nums =3; //same 
	nums='4'; // error coz static type is int

	dynamic nums= 20;
	nums ="22";
	// no err coz it's dynamic type not static so accepts all, but it's not recommended
```

### class object concept in dart
---

eg:

```dart

class AppTextStyles{
	String heading;
	AppTextStyles(this.heading); 
}
here 
AppTextStyles(this.heading); 

is same as below 

AppTextStyles(String heading) {
  this.heading = heading;
}

main(){
	TestClass testclass1 = TestClass('testname');
	log(testclass.name);
}
and also note: every constructor is act like a method
```
eg:
```dart
class AppTextStyles {
  static const String title = "Hello";
}

main(){
	log(testclass.name);
}
```
- here **static** rep, which is like defined that value in that class , it cannot be objectify, we didn't need an **object** to access this
- we can directly access with **AppTextStyles.title** directly without object through.
---
eg: 
```dart
class AppTextStyles {
  String heading;
}
it get's error Non-nullable instance field 'heading' must be initialized.  
Try adding an initializer expression, or a generative constructor that initializes it, or mark it 'late'.
```
- static type of heading is *String*, but here i represented as String but didn't **added any value which represent it is string**, currently 
	- heading holds = **null**; but null is not type Of String , that's why getting error **null camed** but  u said that it's String , that's why got error:
	- sol:
		- 1) simply initialize with ='';
		- 2) or add *late*, but definitely add value later
		- 3) pass through  Constructor so=> AppTextStyles(this.heading);
			- or AppTextStyles(this.heading = "here"); and also we can have option to pass through constructor. 
		- 4) *make it nullable* like String *?* heading; 
			- here when compiles , *String or null* is **acceptable** that's why no error
				- coZ initalized with **null**
---
- eg:
```dart
class AppTextStyles {
  final String? heading;
  // AppTextStyles(this.heading);
}
```
- if we declared a **final** variable then it must be initialized (with '=')
- here will surely get an error so
```dart
class AppTextStyles {
  final String? heading='';
  or
  final String? heading=null; // coz null also acceptable
  or add constructor through passing
  but note: cannot modify this value after initialized
}
```
---
**eg:**
```dart
class TestClass {
	String name;
	TestClass(this.name);
}
main(){
	TestClass testclass1 = TestClass('testname');
	log(testclass.name);
}
```
- what it meant , actually here *TestClass* creates object **testclass1** it holds the value 'variable name's content' 
---
- **eg2:**
```dart
class TestClass {
	String name='already_initialized';
}
main(){
	testclass.name="new_name";
	log(testclass.name);
}
```
---
- here replaces *already_initialized* with **new_name**, but if didn't passed from **object** then name's default will take , that's : *already_initialized* .
- **eg 3:**
```dart
class TestClass {
	String name='already_initialized';
	TestClass(this.name);
}
main(){
	
	TestClass testclass1 = TestClass('testname');
	// here testname will print , coz we replaced def content with constructed passing like , coz here also we can pass through constructor, 
	log(testclass.name);
	testclass.name="new_name";
	
	// it also possible coz it's not final so we can re-set  also
	log(testclass.name);
}
```
- here also already initialized but constructor through we can pass also , that' s why i passed , also we can edit from *object* so we can change that name's content from that object.
- **eg 4:**
```dart
class TestClass {
	String name='already_initialized';
	TestClass(this.name);
}
main(){
	
	TestClass testclass1 = TestClass('testname');
	// here testname will print , coz we replaced def content with constructed passing like , coz here also we can pass through constructor, 
	log(testclass.name);
	testclass.name="new_name";
	
	// it also possible coz it's not final so we can re-set  also
	log(testclass.name);
}
```
---
---
### Constructor Parameters
---
