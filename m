Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0BF606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 11:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DCOeC5Le;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC134ryN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cNh5KnRB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0AyFYxGdDEE904QlQ1BKuGSD0zbiFQXr88rqQE5e1QE=; b=DCOeC5LeE1PaEFdKA4pH8IseiS
	RRRSTwzofu4ELb9cc74gQ/CMdgjOO6D5zbGSAz2biPH8GWHe+pCdnu3pCSZzUN5dE+NImBxi3bulK
	d5I+pOHPdHhPOkYlUG7Bco+roZ2eqaQmL7oMf1Kx7PkJgJzTvR9CNjB7vF5ch2fZrQIdSw6TzZ+MG
	zfMyti5cwOIxRyCKO524azcDEc1QqbnBdslB+qv95A4+xVPPkyEuPN1qBkahDc4soOAc6mhxfdhJR
	hnK37epCRpwtisVvhjgW+YFg2It0sw1Vn7QwMGdHB/DPWxtMee3+WG0jm253LUe45beWCC7V6Gx0b
	kBmQ2pNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatPt-00000008rkH-1ApK;
	Tue, 08 Dec 2026 11:31:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatPi-00000008rjO-2QzA
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 11:31:28 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQtJe2599468
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 11:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fUhMBrQVlCE80E/llBab0+4G
	xajOyDeSNGPSXtuTDUA=; b=WC134ryN8d0YfGALzdLZ2dQdNRsbNzRm1oHIkKYS
	uXBkwXptWJ0XUBi7siHeFy4Fq5LXHKnMH36A7Ji0apq2aRH46P1HFtegz6a2aaTU
	FgmSlh6dIa0nRN1PmSm/JdC/ZWT2cPUIEdnGCRhTdd6zkqNdmTPp4iHUO20xSWEu
	L9L5w5vJBBJkKutRRhjR1UNWPjqnUG2ZnqPAKYKDfkJWxBbPhhexGmQ4neV6rXq1
	CIBQmMEEZFkiTnD5oDIo2ayUWzFEh7CEbRt4btlSRG+ImV751qWJe9f9/6YFKybK
	4AIaEdeUz+BsJ6xKSiRjmqKn2XpP1wDQSTQjVBPI6Ud0YA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctvfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 11:31:17 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1454990b3a.2
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729476; x=1797334276; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
        b=cNh5KnRB1g7D6nHV5Oc9k5IPgF6V/p8t9Kgy/0490+KzJnyExNQymIyEXOdRalDwHx
         Pef5vEZ9g+pqD8960arhqJL6GJONq7lmGouNCtnHtJ0da6FegJELVSZodCcIvkQzVjEm
         K/BBJxsITD6Pb5LVwY75xtRCJVTZH2c+Num63cpj6RhpJCCMCjTYrJBKrDZ5CWa/0eS9
         ecMGSAZo3tAOua6dkodqlXd3OBXfEyLR9nA5TCtgD0BKiAHlSkBeDY9ugwPVhvfeGQU/
         gCQoLo4nkHcCiwkR9mvkpTimrnjzzmPsdNyLE1HqH/zueUyyT/3XpVADJZYQF9f0juDv
         /a/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729476; x=1797334276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
        b=pqQbkDwnUcWdbHougHWiiQ5c2onGVgRg5WH0Y/JAt7on0A8HFhxmbgachHlyhcTfei
         Vj4nAvios2kx2YGe/s3vFYalMMtIY1fQerG5LE2+q3uzaQTAJE3NOtQxaBKFRrjM/5su
         52+uzmnZguQkAaWhuvf+5NnL+BebTRqJ2MVGadFWI42GnNjfN7IGRGwfpB88A7LTDDtO
         2NOpQ/Ztb6WE9reFUxpK9MdKuM8ow/mbj3RCzn+dhHbwigpZ1I+sUmudp8PF1c7lea+K
         S+HEZfBzN0uz+didoczS7iTKx1lruwUN+Pwv7uWMai3/4m0zhJT3hYrWJ6DrdVWz/4uG
         KNpQ==
X-Forwarded-Encrypted: i=1; AL+hErHINi3flm5/3QJzCH8mUtI6yluQi4an9v9Qduu1zT2AIuIhIXxHrvJ7gjqzzb5moC6lJcckgKK0Ra0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+WwQkRnQSYd2fJE3DHpuq4cvzjcWl1OLeu8UaswXfixy6ZTRmE
	J+w5YUotUVasu4zPwJJPX7s8NrH1ao0CO+a4TWrERzKaq2DKUmH/bgmf4xxzX6LHd5X97npwH1f
	abEmMbQnigxJQ3tRYlUdxCzJEBcgwbEi4+PbI0WDPugQneyj8zCN71k8iHJxjJZehb2Ii
X-Gm-Gg: AZFdTZe+mNkA3Jr14TUL8MP3rwoLRlJZXXjm/r+zJxP4ONLmAKsIb2SGEqxYgxeXH5G
	XAqNnvW5xUSz1SZGhAvxtN5UOfUsey2ZNJQjZSdKxT/3qkc3MLquC6MZ3Lf9R6euhkKvihDbrMv
	sWx+rtnFreWsxUeAz7mw1ich4edW9CUteqyKqYJ3BJDxl6nUeme9GoQuv7bfJj/FARCiJ3noHbk
	YDlgoKwl2bOWv7eUOULpW5QqR4H2pjnIznjrd4FnS11M4H6CI0ViO1FgMi3/pSYdvHVGnhvsvVB
	LdhwMYszj8BaMVkDFokvJa9o2y8zMYX6Bm+PSjMDeaR1QCIiGSWtExHzotyJzYEf2oXNSqKdA3H
	1CWJf1UvxdCQ+rY7MG6nILC2jtcZ6Gqv2Dlw6XM8heMArEIIzJ03bdZQjC5X3kA==
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7385464b3a.38.1796729476313;
        Tue, 08 Dec 2026 03:31:16 -0800 (PST)
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7385440b3a.38.1796729475759;
        Tue, 08 Dec 2026 03:31:15 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm7853259b3a.12.2026.12.08.03.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:31:15 -0800 (PST)
Date: Tue, 8 Dec 2026 17:01:09 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axfqfYcuaxScu03B@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
 <axKfBUNeA1T75DLT@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <axKfBUNeA1T75DLT@lore-desk>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17ea85 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=x6BpqCA7R181T9yhIvAA:9 a=CjuIK1q_8ugA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: fBCvVWHFtDUQcv7x_0garmUhqu8Td3FC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX6H6QB34NB1RX
 RCq3fa+AO2tSdLFMmCmzZqW7V+jPCk+HeuZsUivptjyVHdJeONLGvAHnuysJxad1gD9CEv+hS82
 B+2G+iEAWhtaCaxKIHbyBd2ruBgNFwUxADWZKGEWjFcv7gL/jYN/vartjYL5JuwOR2VIOhDqY/t
 OPvi20JD8/6iG9eygQizKZv1oTAGxXg5w+uxJHKehVw/p/cHnTRL9EMkKg8ThF1SpchDnPflfZz
 jB60BiJ9ZY6AHFtxtnIVvy9KlOqKItfWp6Vt+2U+DJhb4BphnYqEIH6qFhLeY31ZJwlcmt8rB9d
 T8anmQ0Q3plE9+92Wsdum+rikOCuxNyB+aeEXcYoqLDjEeFieEdhoynO9aB/LaRQVl9WM7RSX52
 V82wSfRZPA29RNJt6p2bk4F2vqCZGxCYkTveBi+hBu2pZnqa8q/UNn2WqyHNwGESJd4cuPM17Mi
 HvVIGlI9en2dvX8obwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX/hhy3inc8tBT
 wA4fhQfV9fKTUiWM7fHOeAPCecFEMkZR7InotlB9UeArC2YI82AcV3Iquk71coiLvH85LOcMFv2
 cRGV9cjzENHmGOrKxzonvqE2POcvVDk=
X-Proofpoint-GUID: fBCvVWHFtDUQcv7x_0garmUhqu8Td3FC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_033123_890316_FFDC7566 
X-CRM114-Status: GOOD (  21.23  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:07:49PM +0100, Lorenzo Bianconi wrote:
> >  
> > +static int
> > +qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
> > +				 int submode, void (**init)(struct regmap *regmap))
> > +{
> > +	switch (submode) {
> > +	case PHY_INTERFACE_MODE_SGMII:
> > +	case PHY_INTERFACE_MODE_1000BASEX:
> > +		/* 1.25 Gbaud */
> > +		*init = match_data->init_1g;
> > +		break;
> > +	case PHY_INTERFACE_MODE_2500BASEX:
> > +		/* 3.125 Gbaud */
> > +		*init = match_data->init_2p5g;
> > +		break;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +
> > +	return *init ? 0 : -EINVAL;
> 
> I guess you can run the function here instead of returning it, right?
> 

You are probably right. I was trying to have a generic function that
would work for both the validate and init functions, but this is
probably too complicated. More details below.

> > @@ -325,15 +348,13 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
> >  					 int submode,
> >  					 union phy_configure_opts *opts)
> >  {
> > +	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
> > +	void (*init)(struct regmap *regmap);
> > +
> >  	if (mode != PHY_MODE_ETHERNET)
> >  		return -EINVAL;
> >  
> > -	if (submode == PHY_INTERFACE_MODE_SGMII ||
> > -	    submode == PHY_INTERFACE_MODE_1000BASEX ||
> > -	    submode == PHY_INTERFACE_MODE_2500BASEX)
> > -		return 0;
> > -
> > -	return -EINVAL;
> > +	return qcom_dwmac_sgmii_phy_select_init(data->match_data, submode, &init);
> 
> Why is it needed here? It seems you are not using the init function pointer,
> right?
> 

The validate function just needs to return 0 if a matching init callback
is registered for the particular submode. Should I just have a switch
statement here to check if the matching init callback exists, and return
0? In that way qcom_dwmac_sgmii_phy_select_init can just run the matched
function at the end instead of returning a function pointer.

	Ayaan

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
