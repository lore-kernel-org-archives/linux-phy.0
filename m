Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25602606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=02uH7ut3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDIIp4rQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/IQvDcCrypge9b+zINqxM50/GpPolv4XKnNbEkWu/sg=; b=02uH7ut3/Vmmk05TNGoVuHIwFy
	dyHWvtX3hoPr2qr172ApnBAL8P4IBg2o81w0FR9iOL2bOI+caiUDH1NoD8NAdBwCpjKIzaLnsrasa
	lUjlvh+ZdZzWVq+sPX2T/lYZLzjqKOETCr/1UtsNP08n7Y9Qmc5GANdNWF77iVWn5NJRqrRgI/Ej/
	QJxhF27+42DCJzh1tSrTYxh5R/O+l/KY+aegoM8Scx4gNJEqSDuwRCNQdLPETBtz4NKg+jH4Rsjrb
	/lgbXTivrVwz6L9wPykU7AtPqLmp5dKbl/S7twKEcIsVop+bTeaite+X48AElda+u+VL+ekeg1IpT
	yH51Orpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvbF-0000000A9VL-37Wf;
	Tue, 22 Dec 2026 08:52:01 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvbD-0000000A9Uz-3UCs
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 13FB5605E4;
	Tue, 22 Dec 2026 08:51:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C841F000DA;
	Tue, 22 Dec 2026 08:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929518;
	bh=7EzpsIe6kNJLXvcLizQvTataQJjkXByQpufojLCzzKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDIIp4rQrEFa9B+fKRIlIqpGor5ew0I5ELQnbcZpOo2R/Huv0qNpx0SiAeEI0hGFh
	 xKXTMjIEJX9UjYbqZu5MJW2eSn1uU08feXdu/cMBNQHpy6EgoRB3Le4FtYvF5j7xzF
	 u3gmw6R7h//pHd5CBl76kxd6uEQUoX9QtlWF8AAcDhdt0aTvV7mUYTP/f4cIR+R2jM
	 7k4D92nGLjFx6A97fpByvep1RqZUpX8F51NRYZrn35INNFlS1So0pfOsg9JY11TZZo
	 PNPh/UXDxsUBQinPfwLtnXnXXeH0aXkbJlMIh7gkR77UkJu1SvqiC9JVHobHHSIttT
	 CpWR5l90Kvq+w==
Message-ID: <sashiko-outbox-284028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom-edp: bound the DP voltage and pre-emphasis
 levels
To: "Liu Weibin" <liuwb@xiaopeng.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222084023.896845-1-liuwb@xiaopeng.com>
References: <20261222084023.896845-1-liuwb@xiaopeng.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 08:51:58 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxY29tLWVkcDogd3Jv
bmcgYXJyYXkgYXhpcyBpbiBxY29tX2VkcF9zZXRfdm9sdGFnZXMoKQogIHBfbGV2ZWwgY2hlY2sK
LS0KCmNvbW1pdCA3Mjk3NGRmYmNjYmUxMjAyOWMyYTllN2IxY2U3ZWYwY2E1MTg1ZjNlCkF1dGhv
cjogTGl1IFdlaWJpbiA8bGl1d2JAeGlhb3BlbmcuY29tPgoKcGh5OiBxY29tLWVkcDogYm91bmQg
dGhlIERQIHZvbHRhZ2UgYW5kIHByZS1lbXBoYXNpcyBsZXZlbHMKClRoaXMgY29tbWl0IGFkZHMg
Ym91bmRzIGNoZWNrcyBvbiBkcF9vcHRzLT5sYW5lcywgdl9sZXZlbCwgYW5kIHBfbGV2ZWwgaW4K
cWNvbV9lZHBfc2V0X3ZvbHRhZ2VzKCkgYmVmb3JlIGluZGV4aW5nIHRoZSBwZXItbGFuZSBhcnJh
eXMgYW5kIGxvb2t1cCB0YWJsZXMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9xdWFsY29t
bS9waHktcWNvbS1lZHAuYyBiL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1xY29tLWVkcC5jCj4g
aW5kZXggYTNjODkzZjcyOTA4Zi4uOGU2ZDUxNzFlOTRjZiAxMDA2NDQKPiAtLS0gYS9kcml2ZXJz
L3BoeS9xdWFsY29tbS9waHktcWNvbS1lZHAuYwo+ICsrKyBiL2RyaXZlcnMvcGh5L3F1YWxjb21t
L3BoeS1xY29tLWVkcC5jCj4gQEAgLTM2MywxMSArMzYzLDE4IEBAIHN0YXRpYyBpbnQgcWNvbV9l
ZHBfc2V0X3ZvbHRhZ2VzKHN0cnVjdCBxY29tX2VkcCAqZWRwLCBjb25zdCBzdHJ1Y3QgcGh5X2Nv
bmZpZ3VyCj4gIAllbHNlCj4gIAkJY2ZnID0gZWRwLT5jZmctPmRwX3N3aW5nX3ByZV9lbXBoX2Nm
ZzsKPiAgCj4gKwlpZiAoZHBfb3B0cy0+bGFuZXMgPiBBUlJBWV9TSVpFKGRwX29wdHMtPnZvbHRh
Z2UpKQo+ICsJCXJldHVybiAtRUlOVkFMOwo+ICsKPiAgCWZvciAoaSA9IDA7IGkgPCBkcF9vcHRz
LT5sYW5lczsgaSsrKSB7Cj4gIAkJdl9sZXZlbCA9IG1heCh2X2xldmVsLCBkcF9vcHRzLT52b2x0
YWdlW2ldKTsKPiAgCQlwX2xldmVsID0gbWF4KHBfbGV2ZWwsIGRwX29wdHMtPnByZVtpXSk7Cj4g
IAl9Cj4gIAo+ICsJaWYgKHZfbGV2ZWwgPj0gQVJSQVlfU0laRSgqY2ZnLT5zd2luZ19oYnJfcmJy
KSB8fAo+ICsJICAgIHBfbGV2ZWwgPj0gQVJSQVlfU0laRSgqY2ZnLT5wcmVfZW1waGFzaXNfaGJy
X3JicikpCj4gKwkJcmV0dXJuIC1FSU5WQUw7Cj4gKwo+ICAJaWYgKGRwX29wdHMtPmxpbmtfcmF0
ZSA8PSAyNzAwKSB7Cj4gIAkJc3dpbmcgPSAoKmNmZy0+c3dpbmdfaGJyX3Jicilbdl9sZXZlbF1b
cF9sZXZlbF07Cj4gIAkJZW1waCA9ICgqY2ZnLT5wcmVfZW1waGFzaXNfaGJyX3Jicilbdl9sZXZl
bF1bcF9sZXZlbF07CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBwX2xldmVsIGNoZWNrIHVz
ZSBBUlJBWV9TSVpFKCgqY2ZnLT5wcmVfZW1waGFzaXNfaGJyX3JicilbMF0pPwoKcF9sZXZlbCBp
bmRleGVzIHRoZSBzZWNvbmQgZGltZW5zaW9uIG9mIHRoZXNlIDJEIHRhYmxlcywgd2hpbGUKQVJS
QVlfU0laRSgqY2ZnLT5wcmVfZW1waGFzaXNfaGJyX3JicikgY2hlY2tzIHRoZSBmaXJzdCAodl9s
ZXZlbCkgZGltZW5zaW9uLgpBbGwgZm91ciB0YWJsZXMgYXJlIGN1cnJlbnRseSA0eDQgc28gaXQg
ZXZhbHVhdGVzIHRvIDQgdG9kYXksIGJ1dCBub24tc3F1YXJlCnRhYmxlcyB3b3VsZCBieXBhc3Mg
dGhlIGJvdW5kLgoKVGhlIGNoZWNrIGFsc28gYWx3YXlzIG1lYXN1cmVzIHRoZSAqX2hicl9yYnIg
dGFibGVzLCBldmVuIHdoZW4KZHBfb3B0cy0+bGlua19yYXRlID4gMjcwMCBpbmRleGVzIHRoZSAq
X2hicjNfaGJyMiB0YWJsZXMgaW5zdGVhZC4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRw
czovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjIwODQwMjMuODk2ODQ1LTEtbGl1d2JA
eGlhb3BlbmcuY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtcGh5Cg==
