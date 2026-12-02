Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF66606A333
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sySqMIwY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YCFPfm+k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V6SomBsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bRIMT0PX/SGpXN9MnHej9pODwYTmxS+yaXa/IIbtT+8=; b=sySqMIwYa5jtX3h3tYUKRU8ZVL
	WPT56lfaAVSbZ/WL+k+3Twixlej/7awl5pRK8cYFakIehftJCoBkurEQkhD78r35QkfoDMoTFNO8q
	tX+GKxEKFc8GJW+ZDpYxVTvos4G/o8HnXLBZOvqHvWqb7QztfHQNn4AXwq4rAYb96uCVJyW37KynJ
	VjO3EnbetE8ycVq9q+yBS2ujhm3gz6/NgWUEUnRvMCy8xJOcTGeN9vmw1v8b3LsX5301Jm9VHgGo2
	XGQzMAnbZgS0hzXkr7I14HNJ8o9iOPFVv3DpbEVqMfby4kFdnaZoSvXU9VI4UMP1K46Zv1FVQAUVS
	ggfpY9ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi9l-0000000BGP9-1EZE;
	Wed, 02 Dec 2026 11:05:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi9i-0000000BGOd-3KSp
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:05:47 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5J7k4159932
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 11:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=; b=YCFPfm+kzQ+KeIvq
	qlDk7yJMPs/DJcttLF9x/Qkadkq3HX2em8KnILxiRdbiQwtg6ssqhR3zTLtKi6eM
	TbJQMysM5ps2m9xpN7ojz8+AT69/noKmQZ5TtFQZPM+G3lPi/FlUjD4q83sH68Cb
	Mu5obwXhuuGTg8WkatZPO9aW2PwdFcnGHZinNk+CYkoXDOyJPrVogIieQEGy9C2C
	zs4ZIU6IQ54Fo6nkJduS5LGSvr0LmB+RZlmaAmk9K8p0G1CII377pTSi4w6qHQvg
	e9+Z/Bxwn/aWAiBVPbVctCa7Q5yjDhgY2uO3/L0aDqaZPpdPlt5HNDZzRCTLZnek
	JhNqlQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a002f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 11:05:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso1347788585a.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 03:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209545; x=1796814345; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=;
        b=V6SomBsQQCbgRx9W7yoiviLsCsyww1cpEexBx3Htq95lIcy0XgfAPVvEjuDOvJobL8
         VeyiuBMTo2Xte1BhxVPYDRGfaPy5nUbeyCJLywEf4gA7mLH9/q+AYZLFll89aQvm6/Hf
         MOklNLbL5uk1QD/M30zIRRtjOoRQV47QYOR9YE/QBtCOPwqcJb0y/PdaFNeu764Df1SB
         ee8tVdLWJ4XtUbq4uJEip3zpFfUyVDR/L1E/2DooSuUbHdYzuFcHNU8e4d+hCkXIcfc5
         Z2YYSxbPkUjz8AnIJKlrRorqZUpo7yQtRqFwfIjeDJMRPOXwMDwc5e0tHOeDJhQsdgbq
         q/jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209545; x=1796814345;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=og3ajEJDRraIUanQ9jD1B1RqhZUkJkE1X/9yQj8tENk=;
        b=y5fGTPc/y0OrIkBcFyKMWmJeFOgiQvdkl2VEK/ZxJW7H3OPA5DDUWiWoONH5AsggGn
         g6JdZQEfSHlNXDSPhgpaUGhhgopcoGsw6MPwKwwfzANYdEU3FX+MZDI6nctTub2rfId3
         shxvRvqZBAnUal/mLcr/bMI+JVYtl/GYkjvStRuRlYwuWh4HjBobKowm0U+hfJhVoVRm
         CruLCe+faNcqCr0n2aoTQeJeahGBI8CCudd7dIU0EIJQMBYdjM29+Ue7VOYJWaQb4xXD
         aJ7qV1H4ZA7oZ+zehQpd7VfpUlnQrFiFONsKgK5ZYg3SPQhnXIgW6OKDY74AduMvbiy6
         Ihzg==
X-Forwarded-Encrypted: i=1; AL+hErEZv/ZNLos7LMnan/H4j4KaVl2atZhIfRaKzTvP7SD/VVL6yCaM3alx0R0cU62AjpD938JS2llprm0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+GnUri9aGMNH9vUP+gDqpr8GHsHyhObxJhKudaTO4atDFNsW7K
	6q4p4IPDfgDQPTE9mtDEyR2U+C2k7uft9MioxBPEGscxy1ftSedDPkFUht+6xVNtYmO6Ct+kD1Z
	q8VSLLADIkrrTA5WcJ1og7+sbF2hsU+SD4HzAgymiHKOq54hyqREm2v90Ekxqm9HwAQvX
X-Gm-Gg: AZFdTZct7G7dgpdVfZ8FvV4FIJxkQ+PRhJ3b8prMkHDCQgb6kIauhGgtVyxznvRnw6p
	6pI12WSjs5tmNRUqXXzBAfHfQoxirB0ZLJq+JKUT6MbWa48dxoxm99dc7DoqDSgSzF8lLClzw7V
	LVoV+STpYzSM7eJZzauZ9fGO4hQkSlEswBwORVbxpYZfReIrm7hlH+oayKCYNfHTO/ccKT/K8LA
	WbqdSmr71OBNqzDbNksa0GktHewjOASTjO9BGLvC2p8Bu+46+Y2rZiSviQ7tWA5Pi1AW8hzjuDn
	4HM3B+0KmrUJCnXUDv9qdJ1kKf6LCRI799uetFkidUjYL4HSBR4yXVDCWvUSIfJYNmZqh+3d6ZO
	9tuncGzb15Vhw6rstRmYhxOgIJkaVaAQ3kIy+gfMZVWLYMtFJZNE5bWv3fh5O4IrfSGPQC0Outv
	WCCK36c3QNICMK7X2UR7eZgTHAWEsoXv+r0+OG
X-Received: by 2002:a05:620a:444d:b0:949:81fb:c7d7 with SMTP id af79cd13be357-949baca1b5amr7444926485a.83.1796209545292;
        Wed, 02 Dec 2026 03:05:45 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:949:81fb:c7d7 with SMTP id af79cd13be357-949baca1b5amr7444920185a.83.1796209544794;
        Wed, 02 Dec 2026 03:05:44 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1825427285a.32.2026.12.02.03.05.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:05:44 -0800 (PST)
Message-ID: <8e69c51f-4c0f-4853-9cde-023d7fe24fc4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:05:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
 <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
X-Proofpoint-ORIG-GUID: YLSVVi-lEN5_jC29bNbYus1tZBqoSucD
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b0ffb8a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FLyHcNhbEQrPoJo7nF8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX4z/S2w6PQMAV
 qEBIiK/5/nKAC1Howd696cnYexR+knvqpQk90brWGmRcViQgY8ctUOyplFgrMrzfr+P6vIWWo6O
 G4FR5sICfkjmcHMKUCxZ6WzqJGjE+KONUgOFlXeEx0d903op3CoqRt+M1iBkJO8wudV1QPSjgL+
 4+iRRpD58Q8u5FpIIO2HDBRglYFI7CWrVuGurrs/dKRT3rlgoayfOM5yiUKwBaDK7toQuEyQbiy
 rnPRbK2P7G97gdIhseKCY5rP+24QGfWROJ+c77vphQLSgdYqUmZgKtspGyckXzNfvYSyzHWuyeP
 uGrY9wa+BZ+KB2DaLeArsGFQVtu1sZBpLvUinIy7M35B6PEE6yWljaDlCGOeONY879IG88u0K/M
 XXZ+1nYNBBkYt/+eWqEm/t5A5ZhMlUuA3AK9LRP/vxWpzNXpaPHYaU0D9mqawHkeu2EWBio3s60
 LKWm7OW5/KAifz9GIiA==
X-Proofpoint-GUID: YLSVVi-lEN5_jC29bNbYus1tZBqoSucD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX7/YbIHA5y5m3
 6cAbB249VokJwztXmyp2izSwJkmg7/12rCSV2zTGDMada2CYj9fMSR2+4PCrgRJQanbFTxRLcM4
 XH1dS0ngW/5truEFs7+9UTCvQlIrwuo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_030546_843723_E7ED48EB 
X-CRM114-Status: GOOD (  21.50  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTG9pYywKCk9uIDEyLzIvMjAyNiA2OjQ2IFBNLCBMb2ljIFBvdWxhaW4gd3JvdGU6Cj4gSGkg
V2VubWVuZywKPiAKPiBPbiBXZWQsIERlYyAyLCAyMDI2IGF0IDExOjAw4oCvQU0gV2VubWVuZyBM
aXUKPiA8d2VubWVuZy5saXVAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4+Cj4+IEZyb206IEhh
bmd4aWFuZyBNYSA8aGFuZ3hpYW5nLm1hQG9zcy5xdWFsY29tbS5jb20+Cj4+Cj4+IEFkZCBzdXBw
b3J0IGZvciBTTTg3NTAgaW4gdGhlIGNhbXNzIGRyaXZlci4gQWRkIGhpZ2ggbGV2ZWwgcmVzb3Vy
Y2UKPj4gaW5mb3JtYXRpb24gYWxvbmcgd2l0aCB0aGUgYnVzIGJhbmR3aWR0aCB2b3Rlcy4gTW9k
dWxlIGxldmVsIGRldGFpbGVkCj4+IHJlc291cmNlIGluZm9ybWF0aW9uIHdpbGwgYmUgZW51bWVy
YXRlZCBpbiB0aGUgZm9sbG93aW5nIHBhdGNoZXMgb2YgdGhlCj4+IHNlcmllcy4KPiAKPiBXaHkg
bm90IGZ1bGx5IGRlc2NyaWJlIHRoZSBkZXZpY2UgaGVyZT8gSXQgbG9va3MgbGlrZSB0aGlzIHBh
dGNoCj4gaW50cm9kdWNlcyBhIG5vbi13b3JraW5nIGRldmljZS4KPiAKVGhpcyBzcGxpdCBmb2xs
b3dzIHRoZSBhcHByb2FjaCBwcmV2aW91c2x5IHVzZWQgYnkgSGFuZ3hpYW5nLiBJIGFncmVlIAp3
aXRoIHlvdXIgcG9pbnQsIGFuZCBJJ2xsIGZpeCBpdCBpbiB0aGUgbmV4dCB2ZXJzaW9uLgoKVGhh
bmtzLApXZW5tZW5nCgo+IAo+Pgo+PiBSZXZpZXdlZC1ieTogQnJ5YW4gTydEb25vZ2h1ZSA8YnJ5
YW4ub2Rvbm9naHVlQGxpbmFyby5vcmc+Cj4+IFNpZ25lZC1vZmYtYnk6IEhhbmd4aWFuZyBNYSA8
aGFuZ3hpYW5nLm1hQG9zcy5xdWFsY29tbS5jb20+Cj4+IFNpZ25lZC1vZmYtYnk6IFdlbm1lbmcg
TGl1IDx3ZW5tZW5nLmxpdUBvc3MucXVhbGNvbW0uY29tPgo+PiAtLS0KPj4gICBkcml2ZXJzL21l
ZGlhL3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MuYyB8IDIzICsrKysrKysrKysrKysrKysrKysr
KysrCj4+ICAgZHJpdmVycy9tZWRpYS9wbGF0Zm9ybS9xY29tL2NhbXNzL2NhbXNzLmggfCAgMSAr
Cj4+ICAgMiBmaWxlcyBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspCj4+Cj4+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20vY2Ftc3MvY2Ftc3MuYyBiL2RyaXZlcnMvbWVk
aWEvcGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1zcy5jCj4+IGluZGV4IDNhNWI3YzY2NWQzYTkxM2Uw
NjQ4OWU5ODUzNDhiMzhhZjk3YzJmMzkuLmIwYTFmZjVlYzFmOTEzYTVhZjQ0Nzg1NTYzM2U1ZGQ0
NmEzOWRlOWMgMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1z
cy9jYW1zcy5jCj4+ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1z
cy5jCj4+IEBAIC00NTI5LDYgKzQ1MjksMjAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCByZXNvdXJj
ZXNfaWNjIGljY19yZXNfc2E4Nzc1cFtdID0gewo+PiAgICAgICAgICB9LAo+PiAgIH07Cj4+Cj4+
ICtzdGF0aWMgY29uc3Qgc3RydWN0IHJlc291cmNlc19pY2MgaWNjX3Jlc19zbTg3NTBbXSA9IHsK
Pj4gKyAgICAgICB7Cj4+ICsgICAgICAgICAgICAgICAubmFtZSA9ICJhaGIiLAo+PiArICAgICAg
ICAgICAgICAgLmljY19id190YmwuYXZnID0gMTUwMDAwLAo+PiArICAgICAgICAgICAgICAgLmlj
Y19id190YmwucGVhayA9IDMwMDAwMCwKPj4gKyAgICAgICB9LAo+PiArICAgICAgIC8qIEJhc2Vk
IG9uIDQwOTYgeCAzMDcyIDMwIEZQUyAyNDk2IE1icHMgbW9kZSAqLwo+PiArICAgICAgIHsKPj4g
KyAgICAgICAgICAgICAgIC5uYW1lID0gImhmX21ub2MiLAo+PiArICAgICAgICAgICAgICAgLmlj
Y19id190YmwuYXZnID0gNDcxODYwLAo+PiArICAgICAgICAgICAgICAgLmljY19id190YmwucGVh
ayA9IDkyNTg1NywKPj4gKyAgICAgICB9LAo+PiArfTsKPj4gKwo+PiAgIHN0YXRpYyBjb25zdCBz
dHJ1Y3QgY2Ftc3Nfc3ViZGV2X3Jlc291cmNlcyBjc2lwaHlfcmVzX3gxZTgwMTAwW10gPSB7Cj4+
ICAgICAgICAgIC8qIENTSVBIWTAgKi8KPj4gICAgICAgICAgewo+PiBAQCAtNjQwMyw2ICs2NDE3
LDE0IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgY2Ftc3NfcmVzb3VyY2VzIHNtODY1MF9yZXNvdXJj
ZXMgPSB7Cj4+ICAgICAgICAgIC52ZmVfbnVtID0gQVJSQVlfU0laRSh2ZmVfcmVzX3NtODY1MCks
Cj4+ICAgfTsKPj4KPj4gK3N0YXRpYyBjb25zdCBzdHJ1Y3QgY2Ftc3NfcmVzb3VyY2VzIHNtODc1
MF9yZXNvdXJjZXMgPSB7Cj4+ICsgICAgICAgLnZlcnNpb24gPSBDQU1TU184NzUwLAo+PiArICAg
ICAgIC5wZF9uYW1lID0gInRvcCIsCj4+ICsgICAgICAgLmljY19yZXMgPSBpY2NfcmVzX3NtODc1
MCwKPj4gKyAgICAgICAuaWNjX3BhdGhfbnVtID0gQVJSQVlfU0laRShpY2NfcmVzX3NtODc1MCks
Cj4+ICsgICAgICAgLmNzaXBoeV9udW0gPSA2LAo+PiArfTsKPj4gKwo+PiAgIHN0YXRpYyBjb25z
dCBzdHJ1Y3QgY2Ftc3NfcmVzb3VyY2VzIHgxZTgwMTAwX3Jlc291cmNlcyA9IHsKPj4gICAgICAg
ICAgLnZlcnNpb24gPSBDQU1TU19YMUU4MDEwMCwKPj4gICAgICAgICAgLnBkX25hbWUgPSAidG9w
IiwKPj4gQEAgLTY0NTQsNiArNjQ3Niw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNl
X2lkIGNhbXNzX2R0X21hdGNoW10gPSB7Cj4+ICAgICAgICAgIHsgLmNvbXBhdGlibGUgPSAicWNv
bSxzbTgyNTAtY2Ftc3MiLCAuZGF0YSA9ICZzbTgyNTBfcmVzb3VyY2VzIH0sCj4+ICAgICAgICAg
IHsgLmNvbXBhdGlibGUgPSAicWNvbSxzbTg1NTAtY2Ftc3MiLCAuZGF0YSA9ICZzbTg1NTBfcmVz
b3VyY2VzIH0sCj4+ICAgICAgICAgIHsgLmNvbXBhdGlibGUgPSAicWNvbSxzbTg2NTAtY2Ftc3Mi
LCAuZGF0YSA9ICZzbTg2NTBfcmVzb3VyY2VzIH0sCj4+ICsgICAgICAgeyAuY29tcGF0aWJsZSA9
ICJxY29tLHNtODc1MC1jYW1zcyIsIC5kYXRhID0gJnNtODc1MF9yZXNvdXJjZXMgfSwKPj4gICAg
ICAgICAgeyAuY29tcGF0aWJsZSA9ICJxY29tLHgxZTgwMTAwLWNhbXNzIiwgLmRhdGEgPSAmeDFl
ODAxMDBfcmVzb3VyY2VzIH0sCj4+ICAgICAgICAgIHsgLmNvbXBhdGlibGUgPSAicWNvbSx4MXA0
MjEwMC1jYW1zcyIsIC5kYXRhID0gJngxcDQyMTAwX3Jlc291cmNlcyB9LAo+PiAgICAgICAgICB7
IC5jb21wYXRpYmxlID0gInFjb20sZ2x5bXVyLWNhbXNzIiwgLmRhdGEgPSAmeDFlODAxMDBfcmVz
b3VyY2VzIH0sCj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3Fjb20vY2Ft
c3MvY2Ftc3MuaCBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1zcy5oCj4+
IGluZGV4IDczNDAyMzgzOWFiZTllYzZhODliMWE1YzJhMGJkNWU1NDU4NDZjMGUuLjE4ZmYwOTgz
NGY1NzA5MmQ5ZmE3NDk4YWFhMTZhZTE1NGFlOTllOTQgMTAwNjQ0Cj4+IC0tLSBhL2RyaXZlcnMv
bWVkaWEvcGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1zcy5oCj4+ICsrKyBiL2RyaXZlcnMvbWVkaWEv
cGxhdGZvcm0vcWNvbS9jYW1zcy9jYW1zcy5oCj4+IEBAIC05Niw2ICs5Niw3IEBAIGVudW0gY2Ft
c3NfdmVyc2lvbiB7Cj4+ICAgICAgICAgIENBTVNTXzg0NSwKPj4gICAgICAgICAgQ0FNU1NfODU1
MCwKPj4gICAgICAgICAgQ0FNU1NfODY1MCwKPj4gKyAgICAgICBDQU1TU184NzUwLAo+PiAgICAg
ICAgICBDQU1TU184Nzc1UCwKPj4gICAgICAgICAgQ0FNU1NfS0FBTkFQQUxJLAo+PiAgICAgICAg
ICBDQU1TU19YMUU4MDEwMCwKPj4KPj4gLS0KPj4gMi4zNC4xCj4+CgoKLS0gCmxpbnV4LXBoeSBt
YWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
