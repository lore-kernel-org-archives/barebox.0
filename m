Delivery-date: Thu, 17 Dec 2026 20:11:25 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeGsv-002zmG-1o
	for lore@lore.pengutronix.de;
	Thu, 17 Dec 2026 20:11:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 05F762018D4
	for <lore@pengutronix.de>; Thu, 17 Dec 2026 20:11:21 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ffAh+aTO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vT06HXFL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797534681; a=rsa-sha256;
	cv=none;
	b=V76abJ2U3S1PJ1N/lweya+FjYryfdQxGzv6Rn494TxRaNF4fOEUP4v95TI9kFo8AHRR7Rh
	oyVQtW7Y61rOgl/PTj8r/JOb7aheVaAM7d2KvK0cNP3BoLgfYH0KI9M246lehoeVJBsf5c
	bB8tYSIs4c8/P1gpXLrOeZhhzTo773zQf+ef59OVyAph5znXMU2smPl7SXjDvzGcBfRKEF
	JYUljeCkaUaY8g0kXJ0ysafgqIlidNKSS7v9+l0j/CkiS2AEnEmYHry/AngI1Y+0TXoH6G
	468dgcTFFJPTG+lc5hsNFkYXpRDv1OiFUO48VGrnNGBC4aHN+DdDE0KRdcoN8Q==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=ffAh+aTO;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vT06HXFL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797534681;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=yc+y5n6cN+JtY6TVOCjK5URwLEXN16d/OrVeYbMEuoc=;
	b=giMlNTZW+hoqYVTeWMt2W3gM5TfiWfVgCuERA7R2AuRQqOH1i7B5WfzC/NEnRsK1jAyyWc
	8JQ4SMkzLI2cOrm7qPLUQpixHRZzyZfGFX+QPMdBfskiaGRcBZJrnv7dlRu26TVGAnagd7
	Ujj6rhRCMq/oKXLDZrIJCTW/e61REPGiJynEaV4cppH6tsBP1RkOE5474ooKWnfK0BaSSx
	lwy1T8jl2JFFMQk0ROAT+PHlEvxCQp9bc3eb7CGx8ljiTtyaWxnxn5450BxR6mDawI8i7w
	cz0lN1wodEpaQnjKVwIUdi/+WHm7hq/rlW6Bn96yGXvASoEJzVc7aRtmASWc+Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yc+y5n6cN+JtY6TVOCjK5URwLEXN16d/OrVeYbMEuoc=; b=ffAh+aTOS349CsJpg1Rd5xC8PY
	Oo5jRmlpH2rVgUf0/i2PjwxpgiNHsLs1chkI3cfVfMhD0S6fZId0ZfvjsIuNIhMXGMIiOdcASW6dO
	LGq/K+Vji5WtghpCl6ZRO03Sn73Bi4Kot4XfzxZUF3tBnfljTJsdH8+K7V66rEOJ0CMLQmVRpFBRw
	TBpvVXvfJeuWEgXzWOaiLqRxE9y0ohLJkY5EBFpvY8ALIbyznD90gLTmKGYzRSkjmqLwxUCuz/6a4
	z+5JDhSUzyY3RT5Kd7LYdzME93UwN8+74mrTc1NsRMmA/kSYTYWNv68YBgY1dGvBw6XQBiPa8edzP
	YWaNyTrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGrj-00000000DuW-3XYT;
	Thu, 17 Dec 2026 19:10:11 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGri-00000000Dtr-08od
	for barebox@lists.infradead.org;
	Thu, 17 Dec 2026 19:10:11 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-5361e313e63so11711901cf.3
        for <barebox@lists.infradead.org>; Thu, 17 Dec 2026 11:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534609; x=1798139409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yc+y5n6cN+JtY6TVOCjK5URwLEXN16d/OrVeYbMEuoc=;
        b=vT06HXFLqrCsDSK3VpFeQsCBMBK0rWTO0lh83VBbGLKNEECHfIiTp1+aj1bQNEhA29
         bztF6JXfIyvIU2OUf7q/fzPCqBQk/mh9ZLqSkHGaR0gMUnr77nSI1tkYdamD1+fR0IJW
         k+t5jjxbJpqtfuEvUDdnZNyU6KFS2uyN9eKPf/JsdwPzAzazJQJfRmnYGibZBrUWrP0b
         Y3S2+p3+IjTGj4ZDDS34l5W+b5cZ0ANRtOgmfxuoobGGj6OcuIL3ownaj1OJh3y4D37i
         y+38vmFVXQQtqW6yw6CP6FKAjiJjJf+aOmGM15AJ2ktj3/fDBL9yR4XQz+BGNM79Tful
         S5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534609; x=1798139409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yc+y5n6cN+JtY6TVOCjK5URwLEXN16d/OrVeYbMEuoc=;
        b=YkC/QZn/v2jJ2AvMKfCxAnhvOQKsnJ2BYiEcD3rn1Vx26sAYXOemgpgAP1wKNOJwfi
         OIaS3uWGhUoJ6mwjqMQVqGd0/8YUhmOkI+5cC57sTPQxLKrbzaFpkHXlbIe5FrJRs5Hd
         rnpcQK/MA4pfaqhjn4MZ/yFfmq1Rfoc8iw4QITCauGkQXkaBijqbiMFz25mBWCpdDVtL
         aMRT4IuyHkgqWYbikLF6LdPhY+/M9xvEQcgISVjLTNFhjXfRkAjcF5/DQbO3jxhUEbA1
         nua2h0Enf24qd7mAjrfyFUPG6V5YdZ/aO0Y/wvMvJ7AhBM9NlXDS35QAoVfL8cNHe0sG
         0THg==
X-Gm-Message-State: AB4q+uFXzzbF5HiMfjBq7fHqtWvDq28VtZNMFFzvF1rFqsrXnhLw+lQV
	HALDxDF0qNtruGz//Pu68DrjO02vmdY7/P7A618n+BmYEErj2XQVbaffMfXBh8HpGqU=
X-Gm-Gg: AZFdTZdP8MjMLBmgYxxEYZkg/5W2I+4C+cPjRk6bYUYIVBhEjEIwkUHnl/JxjSM2q3L
	j96n5ZFzBQB+29OE+PjDDFcnwQ+XQdvsFaj54+RlVg5tYQ7hCceSfihMj7dzmy54LyXtCjZKjME
	FxSw1YsYIXd6RH9I2XUnbFA36ZeSz1WAfgswVjsmkOhsx5dWeelvpPtQgPAjVHStWnRU01O/J/8
	lFZryh+EkvK8cE/U2ReU5TtkX217fqeEtN7Om32pCRLk/i6rgboIu4i1+0vcgsCH5UOswEC04Gl
	qweU+jxzaU8CDkmJc+ClHYpPd2/Is/z9vGfbVQgAyGSjiJJQyL43CjCXO2k/7AAjpwsraFPZeYp
	JNBdG/E1OUmi9LJLqXevnY67VEiDzLsflK7Wz7nDwNfN4NWAO/OZOqxtF5w06W+9aKSItCN2ma3
	la18/V3SX8fEo1EUZHT0MEHInBr+l+HSBDPa2KOEDyQeN5TQilMk8JeZ++B37AaxVHaXgTly6vC
	8JEQW/dgU6DWm+gVvVDA83JPp3B+VPRc14+/srh9pA7FYZ50YBaUvJ6yaERkMXPxRGVdVery11V
	pKq2GGX9DrqBg4FGx25Qyf83Peqrvvi7kGFNU1MrdTVRfKHE5Jc4AVMXo6EBLfiybEkU0gtdjdV
	IWCljgeufPbLian940gcJiM1vO4RLnoaqFLWG
X-Received: by 2002:a05:622b:3c3:b0:560:472f:591d with SMTP id d75a77b69052e-56050ab7e69mr39003811cf.44.1797534608669;
        Thu, 17 Dec 2026 11:10:08 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm51879871cf.15.2026.12.17.11.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:10:07 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH] CI: build the sandbox target once more with LLVM
Date: Thu, 17 Dec 2026 22:09:59 +0300
Message-ID: <20261217190959.164649-1-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_111010_083697_F8C726AC 
X-CRM114-Status: GOOD (  10.76  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The test matrix only ever builds with the host's default compiler,
    so a change that breaks the clang path goes unnoticed until someone tries
    it by hand. Add one more entry that builds the same sandbox [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:832 listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: 05F762018D4
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::832:received];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: 4ancbc3dr8wsfy8wgwaa8i9efdcorwdw

The test matrix only ever builds with the host's default compiler, so a
change that breaks the clang path goes unnoticed until someone tries it by
hand. Add one more entry that builds the same sandbox_defconfig with
LLVM=1, which the CI container already provides.

The matrix entry sets a new optional `llvm` key and the build step exports
it, the same way the existing `fragment` key is handled. The test result
name includes it as well, so the two sandbox runs do not publish their
results under the same check name.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 .github/workflows/test-labgrid-pytest.yml | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/test-labgrid-pytest.yml b/.github/workflows/test-labgrid-pytest.yml
index fb962b2037..e7a8562906 100644
--- a/.github/workflows/test-labgrid-pytest.yml
+++ b/.github/workflows/test-labgrid-pytest.yml
@@ -82,6 +82,11 @@ jobs:
             lgenv: 'test/sandbox/sandbox_defconfig.yaml'
             defconfig: sandbox_defconfig
 
+          - ARCH: sandbox
+            lgenv: 'test/sandbox/sandbox_defconfig.yaml'
+            defconfig: sandbox_defconfig
+            llvm: 1
+
           - ARCH: sandbox
             lgenv: 'test/sandbox/allyesconfig.yaml'
             defconfig: allyesconfig
@@ -158,6 +163,10 @@ jobs:
           KCONFIG_ADD="${KCONFIG_ADD} common/boards/configs/${{matrix.fragment}}.config"
         fi
 
+        if [ -n "${{matrix.llvm}}" ]; then
+          export LLVM=${{matrix.llvm}}
+        fi
+
         if [ "${{ steps.used-features.outputs.testfs }}" = "true" ]; then
           KCONFIG_ADD="${KCONFIG_ADD} common/boards/configs/enable_dm_testing.config"
           KCONFIG_ADD="${KCONFIG_ADD} common/boards/configs/enable_tlv_sig_testing.config"
@@ -207,5 +216,5 @@ jobs:
       uses: EnricoMi/publish-unit-test-result-action@v2
       if: steps.build.outcome == 'success'
       with:
-        check_name: "Test Results (${{matrix.check || matrix.defconfig}}${{matrix.fragment && format(' + {0}', matrix.fragment) || ''}})"
+        check_name: "Test Results (${{matrix.check || matrix.defconfig}}${{matrix.fragment && format(' + {0}', matrix.fragment) || ''}}${{matrix.llvm && ' + LLVM' || ''}})"
         files: ./*.tests.xml
-- 
2.56.1



