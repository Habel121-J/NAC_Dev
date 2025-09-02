//Generated for Decodeforce programming test
public class ageController{

	public static Integer calculateAge(date dateOfBirth){

		Integer age;

		/* Write your logic below */
        Date Tday = Date.today();
        age = Tday.year() - dateOfBirth.year();

        if(Tday.month() < dateOfBirth.month() || Tday.month() == dateOfBirth.month() && Tday.day() < dateOfBirth.day()){

            age--;
        }


		return age;
	
	}
}