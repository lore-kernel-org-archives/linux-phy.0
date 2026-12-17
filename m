Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDF8606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ix7Ju/c1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xm3qotyn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MgXuXQxi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fgz04OzBTzmp4X4ah7Z2I2JhDUUbHHfqZ6M69hvI9k0=; b=Ix7Ju/c15GD94xKuw38ddnfD0p
	KtJiGjUjS9ffAPN+5usLQc0c+Om9jKbNS5ycKkiY3MsFYuR8Pla4CHNiZw3iak/TQooOxZ1IdIoTQ
	76AVQXOiYphmQS0hT+telclDVF8ce6T0H54GhtKUq+UheJDsuioZDJbZmggrxrdHjhelp6Aeoz4Vv
	uUIzdHOqa8oQqmjTiXv/5BxRvkd7EKsmQekLd87LTpe8xcKHQoYq7GtJoW52NHGizpM2M8N0NZV7J
	YG+pcv02QRuXPU3Osj1gVN8O5HVZgoOalluM2YhAXO/sYyx4TDmnK5fHJgn8Zn/mywHVVrlQ/ZzEL
	+w1Y7LtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBqa-0000000Gw4y-0sY5;
	Thu, 17 Dec 2026 13:48:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBqW-0000000Gw4D-3Pon
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:48:38 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqU31023038
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=; b=Xm3qotyny5GOWX7R
	G1bvARDIm3FyMLKnHmGocm/B+InwlSS/kx0kijKCSU9rIWpZ1zRb3ivOgB51jh3U
	uSnASA/WXmx2FtVVPQCvkPKk7au/dfQLCPIpd7f5sm9hTIxQN3bHJF4ShYXjh8Db
	nKxOy0vrwWqbCkaVdjvh0gP3/N02pILaoz3W0MTLYKqfZGVDgHsByZ7vDNiNIBqK
	yt939SoZG4xzHS09O8eP6RrHE9IFHBsFTeTwmCoMoHyr08fNPelRoA9ayzbE8AdP
	rekoWBb/qd2kWe9u12XIXzKB5zvDzCpWNa2MTnEWHg/EN/eRaV7nlkYJq0ikG6a6
	rmItfg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3txy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:48:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso8653755ad.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515315; x=1798120115; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=;
        b=MgXuXQxi8WSR+20R9Z9XiqWRF2V1XzybfdwSs8GTHInlnuOAGuo0h4rvDnjap7fOPu
         wzatx9QxFXwoa+e3EK2ZeK8tiumG/Fs33VDyyoTNgVwaHqgNvcEW8OIZxtASCkHpKdSN
         aYTH4uwOglnC7HsxktepOLRm3ZXQKiVKVx5kYfPJX/b2FgcN8KY4xUFJqSRaFQTKepHX
         5+t2cBO4Y5AI+x76w+PECswn7mstqPHXTBNEH3EeqTNixf7p7JG9G8WRewmGtUHZonbX
         3V28dQrpaKJ69QBfLxLoyog009E9zSD0T/4T8tgbFt3pNt6vvnzfsZFF++OVmvmyY9g6
         9jpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515315; x=1798120115;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syg+shoo2X5b6ftPyB7IH7IPp6zAHn5NRxBMPsyGHLc=;
        b=aOi4eZgOYyquD7AK0CvdPFZr6JGKUjn0mAkHLAtTENLthPZh3NE0Ox1V25NJhEJIUc
         2I4HoQSXKtL6dyBza/t7FtOQlpBEOLlMM2q3uZnmtEgO5Gr9UDsL3un2jzn6crrclxTU
         m453dXnlJY/T2UQazc+f99KWJnD1ZIyv7K1xFSRaQvRVV6MQJkSWpN6AntOgmIPU4PpS
         CT9FbAW2JiGGPnqGVSsLED4ZdAaW++MbOOnenkQRfOHpldkt00tsZTdDCcHCutoKMzJe
         KAfZTwUt7zECEvNoEEvxomyoHQSBFjhRN9jDaelKleYuY60L3kF54AS5yhDQio2NHR41
         e/+Q==
X-Gm-Message-State: AB4q+uFoI7Y2moekdc6gJ7W19lggYJ2oaSMQTJmaG0cZh+9tylX9sW8u
	XNxTGTL4R8rAoSzqitThAG1dlc70QRV0r0jPcyIBnen4rmILNRFAbSoJ7Q1OzUr8fdLNWpNC+Yo
	SghHb4cZAqxzhg4cc3rbgmXTrnFVJVbjj6/IA/QNI3ai8oMgq834y5AvrQeK9PkIjHbJY
X-Gm-Gg: AZFdTZc78J1ENFAVn7QKI2Ikro3n2ZVvbjzs425ebr6SxsJCcw/Mjgh5bGq6S2dMwJD
	4I5ikun5e9cXZLPZuLasqE70jIS+2UDRq31+CTyPURXJgOq17vXa2pkPpHhR5gwqVKji69hVlox
	jrXcbJZGWq8Iv4bmJgU5NieuTLbQLV8RtOEwDaGGK6nYGQhtATJ/toPEKXIpWyQxlbbSgeiRAJj
	6r1SDaMvlG7CBbQwYjaDUg4BkRHPEuCIm6gIr5XepsTpWCW+A27KOyMM3SskqEvKDMinWs7aAOz
	NQPbjWtKO8KxW8kz3aL2E5CHr590t6cUv/4hGR8eSZGmclhhhK0HFSR9qUA+DNcH/AOrIgRrU8R
	CNS39v3ADgjUvLpSQw88byRFcSSCM3I4XcbUOKjnAUDvjyd5vWo/LurYmOa445sBJtwHOeaYHAK
	1pj2xeA5uBDzee
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr17561185ad.20.1797515315298;
        Thu, 17 Dec 2026 05:48:35 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f548eb9209mr17560995ad.20.1797515314769;
        Thu, 17 Dec 2026 05:48:34 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm34261205ad.2.2026.12.17.05.48.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:48:34 -0800 (PST)
Message-ID: <b52ca9ca-db34-42f3-8903-5b2281b38f47@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:18:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-9-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275331@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275331@kernel.org>
X-Proofpoint-ORIG-GUID: EDc0FjTalVPi2D1guabTnVSMcDi7EBFZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/DSBawgE42yR
 zmGgAUnNiwchJs78I772sDrqFvVKq8PLkShDQ0EcKdE3Anwb9ONwRFOgMMVMsZbwM1KU2CIj3bS
 ZDxIEQJ6EmWF7LRDi6dsvqAp6VO+3/tpghg6ySkaV//cyji/ePpcu8IJWuc+vmQDyL41oFncosi
 Vym9lglTTvvjuBxloW31Uxox1gg1kHg3pwYnuCL2DA/efb1VkosjeB+pX69KDddkHi/CDXhQ/CP
 GEFAQXUm8M3R/5l6eamOHzHe6l5uQwrKjUZq3bHQpKMKR2BZB+0Y/btJNqPcTiwUQLnS2BhTg+e
 eM4JuwpKnJpysafxOvPySW5SWw2u9thvYSnuoc/bHoMAkipNKaueCEMQ46+czwRGVyQtR2CV21f
 uXmQNsxdtqzyVDcO8Iq9Ej/ubJ+qnEmeP/nf3GLrnllZtNnKApd8nCVSSlGXoWxIN25omNVcKCx
 +tnRjGx/xnYIINZmcVQ==
X-Proofpoint-GUID: EDc0FjTalVPi2D1guabTnVSMcDi7EBFZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX95u2yE3jXBVs
 m+hFxd3TIOo0SuOh3Zaz31UJ9v24/mVQQxBg2HHvJPdYojvvcz/vJtlY6pOJ0cX7Fa3oFcS+UZC
 +s9QRAsz7c42PYAtdW43zypKjCCSxOc=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23e834 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TdW5Hz8T9F494yQMZf8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_054836_861103_C431B403 
X-CRM114-Status: GOOD (  27.04  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzE3LzIwMjYgNjo0OSBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAz
IHBvdGVudGlhbAo+IGlzc3VlcyB0byBjb25zaWRlcjoKPiAtIFtNZWRpdW1dIHBoeTogcWNvbS1x
bXAtY29tYm86IGlnbm9yZWQgLUVJTlZBTCBpbgo+ICAgIHFtcF9jb21ib19kcF9wb3dlcl9vbigp
IHdlZGdlcyBEUCBQSFkKPiAtIFtMb3ddIHBoeTogcWNvbS1xbXAtY29tYm86IHJlZHVuZGFudCBF
TVBfUE9TVDFfTFZMIHdyaXRlIGluCj4gICAgcW1wX3Y4X2NvbmZpZ3VyZV9kcF90eCgpCj4gLSBb
TG93XSBwaHk6IHFjb20tcW1wLWNvbWJvOiBkdXBsaWNhdGUgc3dpbmcgbG9va3VwIGluCj4gICAg
cW1wX3Y4X2RwX2Rydl9sdmwoKQo+IC0tCj4KPiBjb21taXQgNzljNzJhNzkwNTg4MTkyNDVlMjli
MmExNDk5ZGZiZjI2MWVlY2JiZQo+IEF1dGhvcjogUml0ZXNoIEt1bWFyIDxyaXRlc2gua3VtYXJA
b3NzLnF1YWxjb21tLmNvbT4KPgo+IHBoeTogcXVhbGNvbW06IHFtcC1jb21ibzogQWRkIHBlci1s
aW5rLXJhdGUgYXV4bGVzcy9MRlBTIGFuZCBkcml2ZSBsZXZlbCBmb3IgR2x5bXVyCj4KPiBUaGlz
IGNvbW1pdCBhZGRzIHBlci1saW5rLXJhdGUgYXV4bGVzcyBzZXR1cC9zaWxlbmNlIGFuZCBMRlBT
IHBlcmlvZAo+IHNldHRpbmdzIGZvciBHbHltdXIgRFAsIGludHJvZHVjZXMgcW1wX3Y4X2RwX2Ry
dl9sdmwoKSB0byBsb29rIHVwIGFuZAo+IHZhbGlkYXRlIExOMC9MTjEgZHJpdmUgbGV2ZWxzIGZy
b20gdGhlIHN3aW5nIHRhYmxlLCBhbmQgYWRkcyBhCj4gcW1wX3Y4X2NvbmZpZ3VyZV9kcF90eCgp
IGNhbGxiYWNrIHRvIHVwZGF0ZSB0aG9zZSBkcml2ZSBsZXZlbHMgZHVyaW5nIGxpbmsKPiB0cmFp
bmluZy4KPgo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tcW1w
LWNvbWJvLmMgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+PiBp
bmRleCBmNzQ3Mzc2NWYwMTYzLi5mMDBlZjJkYjIzNzAzIDEwMDY0NAo+PiAtLS0gYS9kcml2ZXJz
L3BoeS9xdWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+PiArKysgYi9kcml2ZXJzL3BoeS9x
dWFsY29tbS9waHktcWNvbS1xbXAtY29tYm8uYwo+IFsgLi4uIF0KPgo+PiBAQCAtMzkyNiwyMyAr
MzkyNyw4NCBAQCBzdGF0aWMgdm9pZCBxbXBfdjRfY29uZmlndXJlX2RwX3R4KHN0cnVjdCBxbXBf
Y29tYm8gKnFtcCkKPj4gICAJcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9zd2luZyhxbXApOwo+PiAg
IH0KPj4gICAKPj4gK3N0YXRpYyBpbnQgcW1wX3Y4X2RwX2Rydl9sdmwoc3RydWN0IHFtcF9jb21i
byAqcW1wLCB1OCAqbHZsKQo+PiArewo+PiArCWNvbnN0IHN0cnVjdCBwaHlfY29uZmlndXJlX29w
dHNfZHAgKmRwX29wdHMgPSAmcW1wLT5kcF9vcHRzOwo+PiArCWNvbnN0IHN0cnVjdCBxbXBfcGh5
X2NmZyAqY2ZnID0gcW1wLT5jZmc7Cj4+ICsJdW5zaWduZWQgaW50IHZfbGV2ZWwgPSAwLCBwX2xl
dmVsID0gMDsKPj4gKwl1OCBsbl9kcnZfbHZsOwo+PiArCWludCBpOwo+PiArCj4+ICsJZm9yIChp
ID0gMDsgaSA8IGRwX29wdHMtPmxhbmVzOyBpKyspIHsKPj4gKwkJdl9sZXZlbCA9IG1heCh2X2xl
dmVsLCBkcF9vcHRzLT52b2x0YWdlW2ldKTsKPj4gKwkJcF9sZXZlbCA9IG1heChwX2xldmVsLCBk
cF9vcHRzLT5wcmVbaV0pOwo+PiArCX0KPj4gKwo+PiArCWlmIChkcF9vcHRzLT5saW5rX3JhdGUg
PD0gMjcwMCkKPj4gKwkJbG5fZHJ2X2x2bCA9ICgqY2ZnLT5zd2luZ19oYnJfcmJyKVt2X2xldmVs
XVtwX2xldmVsXTsKPj4gKwllbHNlCj4+ICsJCWxuX2Rydl9sdmwgPSAoKmNmZy0+c3dpbmdfaGJy
M19oYnIyKVt2X2xldmVsXVtwX2xldmVsXTsKPj4gKwo+PiArCWlmIChsbl9kcnZfbHZsID09IDB4
RkYpCj4+ICsJCXJldHVybiAtRUlOVkFMOwo+PiArCj4+ICsJKmx2bCA9IGxuX2Rydl9sdmwgJiBE
UF9QSFlfVFhuX1RYX0RSVl9MVkxfTUFTSzsKPj4gKwlyZXR1cm4gMDsKPj4gK30KPiBbU2V2ZXJp
dHk6IExvd10KPiBDb3VsZCB0aGlzIHNoYXJlIHRoZSBzd2luZy10YWJsZSBsb29rdXAgd2l0aCBx
bXBfY29tYm9fY29uZmlndXJlX2RwX3N3aW5nKCk/Cj4KPiBxbXBfdjhfZHBfZHJ2X2x2bCgpIHJl
cGVhdHMgdGhlIGxhbmUtbWF4IGxvb3AgYW5kIGxpbmtfcmF0ZSA8PSAyNzAwIHRhYmxlCj4gc2Vs
ZWN0aW9uIGZyb20gcW1wX2NvbWJvX2NvbmZpZ3VyZV9kcF9zd2luZygpIHdpdGggYSBzbGlnaHRs
eSBkaWZmZXJlbnQKPiAweEZGIHNlbnRpbmVsIGNoZWNrLCBhbmQgcW1wX3Y4X2NvbmZpZ3VyZV9k
cF90eCgpIGVuZHMgdXAgcnVubmluZyBib3RoCj4gYmFjay10by1iYWNrLiAgQSBzbWFsbCBzaGFy
ZWQgaGVscGVyIHRvIHJlc29sdmUgYW5kIHZhbGlkYXRlIHRoZSBzd2luZyBhbmQKPiBwcmUtZW1w
aGFzaXMgZW50cmllcyB3b3VsZCBhdm9pZCB0aGUgZHVwbGljYXRpb24gYW5kIGtlZXAgdGhlIHNl
bnRpbmVsCj4gY2hlY2tzIGNvbnNpc3RlbnQuClRoZSB0d28gZnVuY3Rpb25zIHNlcnZlIGRpZmZl
cmVudCBoYXJkd2FyZSBibG9ja3Mg4oCUIGNvdXBsaW5nIHRoZW0gaW50byBhIApzaGFyZWQgaGVs
cGVyIHdvdWxkIG9ic2N1cmUgdGhhdCBkaXN0aW5jdGlvbi4KPj4gKwo+PiArc3RhdGljIHZvaWQg
cW1wX3Y4X2NvbmZpZ3VyZV9kcF90eChzdHJ1Y3QgcW1wX2NvbWJvICpxbXApCj4+ICt7Cj4+ICsJ
Y29uc3Qgc3RydWN0IHFtcF9waHlfY2ZnICpjZmcgPSBxbXAtPmNmZzsKPj4gKwl1OCBsbl9kcnZf
bHZsOwo+PiArCj4+ICsJaWYgKHFtcF92OF9kcF9kcnZfbHZsKHFtcCwgJmxuX2Rydl9sdmwpKQo+
PiArCQlyZXR1cm47Cj4+ICsKPj4gKwl3cml0ZWwoMHgyYiwgcW1wLT5kcF90eCArIGNmZy0+cmVn
c1tRUEhZX1RYX1RYX0VNUF9QT1NUMV9MVkxdKTsKPj4gKwl3cml0ZWwoMHgyYiwgcW1wLT5kcF90
eDIgKyBjZmctPnJlZ3NbUVBIWV9UWF9UWF9FTVBfUE9TVDFfTFZMXSk7Cj4+ICsKPj4gKwlxbXBf
Y29tYm9fY29uZmlndXJlX2RwX3N3aW5nKHFtcCk7Cj4+ICsKPj4gKwl3cml0ZWwobG5fZHJ2X2x2
bCwgcW1wLT5kcF9kcF9waHkgKyBRU0VSREVTX1Y4X0RQX1BIWV9MTjBfRFJWX0xWTCk7Cj4+ICsJ
d3JpdGVsKGxuX2Rydl9sdmwsIHFtcC0+ZHBfZHBfcGh5ICsgUVNFUkRFU19WOF9EUF9QSFlfTE4x
X0RSVl9MVkwpOwo+PiArfQo+IFtTZXZlcml0eTogTG93XQo+IEFyZSB0aGUgdHdvIDB4MmIgd3Jp
dGVzIHRvIFFQSFlfVFhfVFhfRU1QX1BPU1QxX0xWTCBuZWVkZWQgaGVyZT8KPgo+IEJlY2F1c2Ug
cW1wX3Y4X2RwX2Rydl9sdmwoKSBoYXMgYWxyZWFkeSB2ZXJpZmllZCB0aGF0IHRoZSBzd2luZyB0
YWJsZSBlbnRyeQo+IGlzIG5vdCAweEZGLCBxbXBfY29tYm9fY29uZmlndXJlX2RwX3N3aW5nKCkg
d2lsbCBuZXZlciB0YWtlIGl0cyBlYXJseQo+IC1FSU5WQUwgcmV0dXJuIGFuZCBpbW1lZGlhdGVs
eSBvdmVyd3JpdGVzIFFQSFlfVFhfVFhfRU1QX1BPU1QxX0xWTCBvbiBib3RoCj4gZHBfdHggYW5k
IGRwX3R4Mi4gIFVubGlrZSBxbXBfdjRfY29uZmlndXJlX2RwX3R4KCksIHRoZXNlIHdyaXRlcyBj
YW5ub3QgYWN0Cj4gYXMgYSBmYWxsYmFjayBhbmQgcHJvZHVjZSBhIHRyYW5zaWVudCB3cml0ZSB0
byBsaXZlIFRYIHByZS1lbXBoYXNpcwo+IHJlZ2lzdGVycyB3aXRob3V0IGFueSBkb2N1bWVudGVk
IGhhcmR3YXJlIHJlcXVpcmVtZW50LgpUaGUgcHJlLXdyaXRlcyBlc3RhYmxpc2ggYSBrbm93biBz
dGF0ZSBiZWZvcmUgdGhlIE1VWCBlbmFibGUgYml0cyBhcmUgCnNldCwgbWF0Y2hpbmcgdGhlIHNh
bWUgZGVmZW5zaXZlIHNlcXVlbmNpbmcgYXMgcW1wX3Y0X2NvbmZpZ3VyZV9kcF90eCgpLgo+PiAr
Cj4+ICAgc3RhdGljIGludCBxbXBfdjhfY29uZmlndXJlX2RwX2Nsb2NrcyhzdHJ1Y3QgcW1wX2Nv
bWJvICpxbXApCj4+ICAgewo+PiAgIAljb25zdCBzdHJ1Y3QgcGh5X2NvbmZpZ3VyZV9vcHRzX2Rw
ICpkcF9vcHRzID0gJnFtcC0+ZHBfb3B0czsKPj4gICAJdW5zaWduZWQgbG9uZyBwaXhlbF9mcmVx
Owo+PiArCXUzMiBhdXhsZXNzX3NldHVwLCBhdXhsZXNzX3NpbGVuY2UsIGxmcHNfcGVyaW9kOwo+
PiArCXU4IGxuX2Rydl9sdmw7Cj4+ICsJaW50IHJldDsKPj4gKwo+PiArCXJldCA9IHFtcF92OF9k
cF9kcnZfbHZsKHFtcCwgJmxuX2Rydl9sdmwpOwo+PiArCWlmIChyZXQpCj4+ICsJCXJldHVybiBy
ZXQ7Cj4gW1NldmVyaXR5OiBNZWRpdW1dCj4gQ2FuIHJldHVybmluZyAtRUlOVkFMIGhlcmUgd2Vk
Z2UgRFAgbWFpbmxpbmsgYnJpbmd1cCB3aGVuIHFtcC0+ZHBfb3B0cwo+IGNvbnRhaW5zIGFuIGlu
dmFsaWQgdm9sdGFnZS9wcmUtZW1waGFzaXMgcGFpcj8KPgo+IHFtcF9jb21ib19kcF9jb25maWd1
cmUoKSB1bmNvbmRpdGlvbmFsbHkgY29waWVzIGRwX29wdHMgaW50byBxbXAtPmRwX29wdHMKPiBh
bmQgcmV0dXJucyAwIGV2ZW4gd2hlbiBxbXBfdjhfY29uZmlndXJlX2RwX3R4KCkgc2lsZW50bHkg
YmFpbHMgb3V0IG9uCj4gcW1wX3Y4X2RwX2Rydl9sdmwoKS4gIExhdGVyLCBxbXBfY29tYm9fZHBf
cG93ZXJfb24oKSBpZ25vcmVzIHRoZSAtRUlOVkFMCj4gcmV0dXJuZWQgZnJvbSBjZmctPmNvbmZp
Z3VyZV9kcF9waHkocW1wKSwgc2V0cyBxbXAtPmRwX3Bvd2VyZWRfb24gPSB0cnVlLAo+IGFuZCBy
ZXR1cm5zIDAgd2l0aG91dCBoYXZpbmcgY29uZmlndXJlZCB0aGUgY2xvY2tzIG9yIHN0YXJ0ZWQg
dGhlIFBMTC4KPgo+IEluIHRoZSBNU00gRFAgZHJpdmVyLCBtc21fZHBfbGlua19wYXJzZV92eF9w
eCgpIHJlYWRzIHJhdyAyLWJpdCB2X2xldmVsIGFuZAo+IHBfbGV2ZWwgZnJvbSBzaW5rIERQQ0Qg
ZHVyaW5nIGEgRFBfVEVTVF9MSU5LX1BIWV9URVNUX1BBVFRFUk4gcmVxdWVzdAo+IHdpdGhvdXQg
Y2xhbXBpbmcgdl9sZXZlbCArIHBfbGV2ZWwgPD0gMywgYW5kIG1zbV9kcF9jdHJsX3NldF92eF9w
eCgpIHN0b3Jlcwo+IHRoZW0gaW4gY3RybC0+cGh5X29wdHMuZHAgdmlhIHBoeV9jb25maWd1cmUo
KS4gIE9uIHN1YnNlcXVlbnQgYnJpbmd1cCwKPiBtc21fZHBfY3RybF9lbmFibGVfbWFpbmxpbmtf
Y2xvY2tzKCkgcmV1c2VzIGN0cmwtPnBoeV9vcHRzIHdpdGhvdXQgY2xlYXJpbmcKPiB2b2x0YWdl
W10vcHJlW10sIGNhbGxzIHBoeV9jb25maWd1cmUoKSBhbmQgcGh5X3Bvd2VyX29uKCksIGFuZCB0
aGVuIGZhaWxzCj4gaW4gbXNtX2RwX2N0cmxfbGlua19jbGtfZW5hYmxlKCkgYmVmb3JlIGxpbmsg
dHJhaW5pbmcgY2FuIHJlc2V0IHRoZSBsZXZlbHMsCj4gbGVhdmluZyBEUCBicmluZ3VwIHdlZGdl
ZCBhY3Jvc3MgcmV0cmllcyBhbmQgcmVwbHVncy4KPgo+IFZhbGlkYXRpbmcgdm9sdGFnZVtdL3By
ZVtdIGluIHFtcF9jb21ib19kcF9jb25maWd1cmUoKSBiZWZvcmUgdXBkYXRpbmcKPiBxbXAtPmRw
X29wdHMsIGFuZCBwcm9wYWdhdGluZyBlcnJvcnMgZnJvbSBjZmctPmNvbmZpZ3VyZV9kcF9waHko
KSBpbgo+IHFtcF9jb21ib19kcF9wb3dlcl9vbigpLCB3b3VsZCBwcmV2ZW50IGludmFsaWQgbGV2
ZWxzIGZyb20gc3RyYW5kaW5nIHRoZQo+IFBIWS4KCkEgY29tcGxpYW50IHNpbmsgd2lsbCBuZXZl
ciByZXF1ZXN0IGFuIG91dC1vZi1yYW5nZSB2X2xldmVsICsgcF9sZXZlbCAKY29tYmluYXRpb24s
IHNvIHRoaXMgaXMgYSBwcmUtZXhpc3RpbmcgcHJvdG9jb2wgdmlvbGF0aW9uIHNjZW5hcmlvIAp1
bnJlbGF0ZWQgdG8gdGhpcyBwYXRjaC4KClRoYW5rcywKCk5hYmlnZSBBYWxhCgo+CgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
