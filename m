Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC91B606A32F
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 08:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=whPjNkDI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoOiuGr3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vkaH/V8OmWihk2BF+RGxYZhAu5XhKvsxAfir+EIBBno=; b=whPjNkDI1TYoekGtXDmHqSxaSt
	S7U6kCBxx/cUTNKmwZ8h4fFckQ7rJYkI6/GCRaxvwOP1ezGIcrdY2UhJX1u14N8T2I3ZsLrnfxV4f
	YavgEIVnusSV8gHkibA020Dz+8Ris+V0LdXTtvLSUT5ZUSFHjsqA8gDm0oNZLP/G0zRsBRck/twW4
	Ztp4cEwll2TYtmDU9k9Gbvxo8uNZowKOPaifty6570KOffkqXmyWEYlZKc62+7d+SESUKQ+I4HGOr
	2qSPkEc5SGs4/2nsUUOp2NXqNC2gBDtTRoKPqjVqV4b6FZP8wEpIsq8EBsm39nLx/zM0tcxt5MOGj
	iM/CAQAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeStD-00000001Wh1-2czd;
	Fri, 18 Dec 2026 08:00:31 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeStD-00000001Wgt-0XNa
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 08:00:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1719E407C2;
	Fri, 18 Dec 2026 08:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1721F000D9;
	Fri, 18 Dec 2026 08:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580830;
	bh=5VC13NKuFE7Ky7NNElwK8pjxdN3ETDrPRNdIzs2RXgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RoOiuGr3eXNeZSjEWw43UibkHyj3wLwNvUtnOduXcJ1gGL6eEmomHcHpQGSf3ukNL
	 fjibwH51N7OX+oO4J9IjFv2lNw+nh58+J4cu5KmKwJUPaeTImdT9vxiDUggr9ucJxq
	 Qc+87uRw57pOyvwt3bruffroCFHLqc3/exHwhgfzKvH7v4x8+JtR6dgUP0gHlzrLBG
	 v7LTXoVrUC+Qi8AOZyzRK1du767e6w1Np3Cbd90U868c5sKPIB3Hg4DXBjtGSClyG8
	 ct+1vAbIV7Cw/HmOPmjbIV7Yenu4RT6ao76oDthWDS8+dMID3kZMWFbHzzehaNCFFv
	 dt2gisZHWkWtw==
Message-ID: <sashiko-outbox-276961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:00:29 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogcWNvbTogcWNv
bV9kd21hY19zZ21paV9waHlfc2NtaV9wb3dlcl9vZmYoKSBsZWF2ZXMgZ2VucGQKICB2b3RlIHNl
dAotIFtMb3ddIHBoeTogcWNvbTogbWlzc2luZyBkZXYtPnBtX2RvbWFpbiBjaGVjayBpbgogIHFj
b21fZHdtYWNfc2dtaWlfcGh5X3NjbWlfcHJvYmUoKQotLQoKY29tbWl0IGE0OWY0NGZmYTJlYzI0
MTVlY2Q1Mjk1NjMzYTdjYmY3ODJiNDMwOTMKQXV0aG9yOiBKaWNoYW8gWmh1IDxqaWNoYW8uemh1
QG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHFjb206IHNnbWlpLWV0aC1zY21pOiBzd2l0Y2ggZnJv
bSBPUFAgdG8gcGVyZm9ybWFuY2UgZG9tYWlucwoKVGhpcyBjb21taXQgcmVwbGFjZXMgdGhlIE9Q
UCBBUEkgaW4gdGhlIFF1YWxjb21tIFNDTUkgU0dNSUkgUEhZIGRyaXZlcgp3aXRoIHRoZSBnZW5w
ZCBwZXJmb3JtYW5jZSBkb21haW4gQVBJIHNvIG11bHRpLWRvbWFpbiBTb0NzIGNhbiBiZQpzdXBw
b3J0ZWQuICBJdCBhbHNvIGFkZHMgcG93ZXJfb24oKSBhbmQgcG93ZXJfb2ZmKCkgb3BzIHRoYXQg
YXBwbHkgdGhlCnN0b3JlZCBzcGVlZCBsZXZlbCBhbmQgbG93ZXIgaXQgdG8gU1BFRURfMTAgd2hl
biBwb3dlcmVkIG9mZi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3F1YWxjb21tL3BoeS1x
Y29tLXNnbWlpLWV0aC1zY21pLmMgYi9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1zZ21p
aS1ldGgtc2NtaS5jCj4gaW5kZXggODFiZWQ1NzAyYmMxNy4uOGQ5MjE4ZDk1NjhkZSAxMDA2NDQK
PiAtLS0gYS9kcml2ZXJzL3BoeS9xdWFsY29tbS9waHktcWNvbS1zZ21paS1ldGgtc2NtaS5jCj4g
KysrIGIvZHJpdmVycy9waHkvcXVhbGNvbW0vcGh5LXFjb20tc2dtaWktZXRoLXNjbWkuYwoKWyAu
Li4gXQoKPiArc3RhdGljIGludCBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21pX3Bvd2VyX29mZihz
dHJ1Y3QgcGh5ICpwaHkpCj4gK3sKPiArCXN0cnVjdCBxY29tX2R3bWFjX3NnbWlpX3BoeV9zY21p
ICpwcml2ID0gcGh5X2dldF9kcnZkYXRhKHBoeSk7Cj4gKwlzdHJ1Y3QgZGV2aWNlICpkZXYgPSBw
aHktPmRldi5wYXJlbnQ7Cj4gKwlpbnQgcmV0Owo+ICsKPiArCXJldCA9IGRldl9wbV9nZW5wZF9z
ZXRfcGVyZm9ybWFuY2Vfc3RhdGUocHJpdi0+cGRzLT5wZF9kZXZzW3ByaXYtPmFjdGl2ZV9wZF9p
ZHhdLAo+ICsJCQkJCQkgUUNPTV9TR01JSV9QSFlfU0NNSV9NSU5fUEVSRl9MRVZFTCk7Cj4gKwlp
ZiAocmV0KQo+ICsJCWRldl9lcnIoZGV2LCAiZmFpbGVkIHRvIGRyb3Agdm90ZSBvbiBkb21haW4g
JXU6ICVkXG4iLAo+ICsJCQlwcml2LT5hY3RpdmVfcGRfaWR4LCByZXQpOwo+ICsKPiArCXBtX3J1
bnRpbWVfcHV0X3N5bmMoZGV2KTsKPiArCj4gKwlyZXR1cm4gMDsKPiArfQoKW1NldmVyaXR5OiBN
ZWRpdW1dCkRvZXMgcWNvbV9kd21hY19zZ21paV9waHlfc2NtaV9wb3dlcl9vZmYoKSBsZWF2ZSBh
IG5vbi16ZXJvIGdlbnBkCnBlcmZvcm1hbmNlIHN0YXRlIHZvdGUgYWN0aXZlIG9uIHRoZSBkb21h
aW4/CgpCZWNhdXNlIHRoZSB2b3RlIGlzIG5vdCBjbGVhcmVkIHRvIDAgYWZ0ZXIgbG93ZXJpbmcg
dG8gU1BFRURfMTAsCmdlbnBkX3J1bnRpbWVfc3VzcGVuZCgpIHNhdmVzIFNQRUVEXzEwIGluIHJw
bV9wc3RhdGUuICBFdmVyeSBsYXRlciBydW50aW1lCnJlc3VtZSByZXN0b3JlcyBpdCBhbmQgc2Vu
ZHMgYSByZWR1bmRhbnQgU0NNSSBsZXZlbF9zZXQgcmVxdWVzdCwgaW5jbHVkaW5nCm9uIGluYWN0
aXZlIGRvbWFpbnMgaW4gbXVsdGktZG9tYWluIGNvbmZpZ3VyYXRpb25zLgoKV2l0aCB0aGUgZGV2
bSBjbGVhbnVwIGFjdGlvbiByZW1vdmVkLCBkcml2ZXIgdW5iaW5kIGNhbiBhbHNvIGxlYXZlCmdl
bnBkLT5wZXJmb3JtYW5jZV9zdGF0ZSBvcnBoYW5lZCBpZiBydW50aW1lIHN1c3BlbmQgaGFzIG5v
dCBjb21wbGV0ZWQKYmVmb3JlIHBtX3J1bnRpbWVfZGlzYWJsZSgpLCBhcyBnZW5wZF9kZXZfcG1f
ZGV0YWNoKCkgb25seSBkcm9wcwpkZWZhdWx0X3BzdGF0ZSBhbmQgZG9lcyBub3QgcmUtZXZhbHVh
dGUgdGhlIGRvbWFpbiBzdGF0ZSBvbiByZW1vdmFsLgoKU2luY2Ugc2NtaV9wZF9zZXRfcGVyZl9z
dGF0ZSgpIHJldHVybnMgMCB3aXRob3V0IG1lc3NhZ2luZyBmaXJtd2FyZSBmb3IKc3RhdGUgMCwg
Y2xlYXJpbmcgdGhlIHZvdGUgdG8gMCBoZXJlIGFuZCB2aWEgYSBkZXZtIGFjdGlvbiB3b3VsZCBh
dm9pZApib3RoIGlzc3Vlcy4KClsgLi4uIF0KCj4gKwlpZiAoY2ZnLT5udW1fcGRzID09IDEpIHsK
PiArCQkvKgo+ICsJCSAqIFRoZSBkZXZpY2UgY29yZSBoYXMgYWxyZWFkeSBhdHRhY2hlZCB0aGUg
c2luZ2xlIHBlcmZvcm1hbmNlCj4gKwkJICogZG9tYWluIGJlZm9yZSBwcm9iZS4gV3JhcCBpdCBz
byB0aGUgcmVzdCBvZiB0aGUgZHJpdmVyIGNhbgo+ICsJCSAqIGFsd2F5cyBhZGRyZXNzIHRoZSBh
Y3RpdmUgZG9tYWluIHRocm91Z2ggcGRzLT5wZF9kZXZzW10uCj4gKwkJICovCj4gKwkJcHJpdi0+
cGRzID0gZGV2bV9remFsbG9jKGRldiwgc2l6ZW9mKCpwcml2LT5wZHMpLCBHRlBfS0VSTkVMKTsK
PiArCQlpZiAoIXByaXYtPnBkcykKPiArCQkJcmV0dXJuIC1FTk9NRU07Cj4gKwo+ICsJCXByaXYt
PnBkcy0+cGRfZGV2cyA9IGRldm1fa2NhbGxvYyhkZXYsIDEsIHNpemVvZigqcHJpdi0+cGRzLT5w
ZF9kZXZzKSwKPiArCQkJCQkJICBHRlBfS0VSTkVMKTsKPiArCQlpZiAoIXByaXYtPnBkcy0+cGRf
ZGV2cykKPiArCQkJcmV0dXJuIC1FTk9NRU07Cj4gIAo+IC0JcmV0ID0gZGV2bV9hZGRfYWN0aW9u
X29yX3Jlc2V0KGRldiwgcWNvbV9kd21hY19zZ21paV9waHlfc2NtaV9kcm9wX2xldmVsLCBkZXYp
Owo+ICsJCXByaXYtPnBkcy0+cGRfZGV2c1swXSA9IGRldjsKPiArCQlwcml2LT5wZHMtPm51bV9w
ZHMgPSAxOwo+ICsJfSBlbHNlIHsKCltTZXZlcml0eTogTG93XQpTaG91bGQgdGhpcyBicmFuY2gg
Y2hlY2sgdGhhdCBkZXYtPnBtX2RvbWFpbiBpcyBub24tTlVMTD8KCklmIHBvd2VyLWRvbWFpbnMg
aXMgb21pdHRlZCBvciBoYXMgbW9yZSB0aGFuIG9uZSBlbnRyeSBpbiBEVCwKZ2VucGRfZGV2X3Bt
X2F0dGFjaCgpIHJldHVybnMgMCB3aXRob3V0IGF0dGFjaGluZyBhIGRvbWFpbi4gIFByb2JlIHRo
ZW4Kc3VjY2VlZHMgaW5zdGVhZCBvZiBmYWlsaW5nIGxpa2UgdGhlIGVsc2UgYnJhbmNoLCBsZWF2
aW5nIGEgUEhZIHByb3ZpZGVyCnRoYXQgZmFpbHMgZXZlcnkgcGh5X3Bvd2VyX29uKCkgd2l0aCAt
RU5PREVWLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9w
YXRjaHNldC8yMDI2MTIxOC1xY29tLXNnbWlpLXNjbWktc2E4Nzk3cC12MS0wLWMxNmUyY2E0MDVi
N0Bvc3MucXVhbGNvbW0uY29tP3BhcnQ9MgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGlu
dXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
